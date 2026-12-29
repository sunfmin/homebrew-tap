# macho_fixture.rb <file> <arch,...> [<team> [<flags>]]: writes the least
# Mach-O that macho.rb reads, signed with a certificate made here in the
# team's name: Linux has no codesign. For signer_test.sh.
require "openssl"

file, archs, team, flags = ARGV
team ||= "HL27PWAKDF"
flags = Integer(flags || "0x10000")
CPU = { "x86_64" => 0x01000007, "arm64" => 0x0100000c }.freeze

def blob(magic, body)
  [magic, body.bytesize + 8].pack("N2") + body
end

key = OpenSSL::PKey::RSA.new(2048)
cert = OpenSSL::X509::Certificate.new
cert.version = 2
cert.serial = 7
cert.subject = cert.issuer = OpenSSL::X509::Name.new([["CN", "Developer ID Application: T (#{team})"], ["OU", team]])
cert.public_key = key.public_key
cert.not_before = Time.now - 60
cert.not_after = Time.now + 3600
cert.sign(key, OpenSSL::Digest.new("SHA256"))

slices = archs.split(",").map do |arch|
  code = ([0xfeedfacf, CPU.fetch(arch), 0, 2, 1, 16, 0, 0].pack("V8") + [0x1d, 16, 8192, 8192].pack("V4")).ljust(8192, arch)
  hashes = [code[0, 4096], code[4096, 4096]].map { |page| OpenSSL::Digest::SHA256.digest(page) }.join
  names = "demo\0#{team}\0"
  fields = [0x20200, flags, 52 + names.bytesize, 52, 0, 2, 8192].pack("N7") + [32, 2, 0, 12].pack("C4") + [0, 0, 57].pack("N3")
  directory = blob(0xfade0c02, fields + names + hashes)
  mode = OpenSSL::PKCS7::DETACHED | OpenSSL::PKCS7::BINARY
  cms = blob(0xfade0b01, OpenSSL::PKCS7.sign(cert, key, directory, [], mode).to_der)
  start = 12 + 16
  all = [2, 0, start, 0x10000, start + directory.bytesize].pack("N5") + directory + cms
  code + blob(0xfade0cc0, all).ljust(8192, "\0")
end

if slices.size == 1
  File.binwrite(file, slices.first)
else
  offset = 4096
  head = [0xcafebabe, slices.size].pack("N2")
  body = "".b
  slices.zip(archs.split(",")) do |slice, arch|
    head += [CPU.fetch(arch), 0, offset + body.bytesize, slice.bytesize, 12].pack("N5")
    body += slice
  end
  File.binwrite(file, head.ljust(offset, "\0") + body)
end
