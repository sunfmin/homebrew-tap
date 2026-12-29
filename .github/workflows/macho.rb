# macho.rb <archs> <file>...: each file is a Mach-O holding exactly <archs>
# (`x86_64 arm64` or `arm64`), each slice signed by our Developer ID with the
# hardened runtime. Run by signer.sh on Linux, which has no codesign; tested
# by signer_test.sh. It reads the signature itself: every page's hash is the
# one in the code directory, and the directory's signature is by the
# certificate it carries, which names our team. It cannot tell that Apple
# issued that certificate and has not revoked it, that a trusted timestamp is
# there, or that Apple notarized the file: the signer's Mac checks those.
require "openssl"

TEAM = "HL27PWAKDF"
CPUS = { 0x01000007 => "x86_64", 0x0100000c => "arm64" }.freeze
RUNTIME = 0x10000

def slices(data)
  case data[0, 4].unpack1("N")
  when 0xcafebabe
    Array.new(data[4, 4].unpack1("N")) do |i|
      _cpu, _sub, offset, size = data[8 + i * 20, 16].unpack("N4")
      data[offset, size]
    end
  when 0xcffaedfe then [data]
  else raise "is not a Mach-O file"
  end
end

# The blobs of the slice's embedded signature by slot: 0 is the code
# directory, 0x10000 the signature over it.
def signature(slice)
  offset = 32
  slice[16, 4].unpack1("V").times do
    command, size, at, length = slice[offset, 16].unpack("V4")
    if command == 0x1d
      all = slice[at, length]
      return Array.new(all[8, 4].unpack1("N")) { |i|
        slot, start = all[12 + i * 8, 8].unpack("N2")
        [slot, all[start, all[start + 4, 4].unpack1("N")]]
      }.to_h
    end
    offset += size
  end
  raise "is not signed"
end

def check_pages(slice, directory)
  hashes, = directory[16, 4].unpack("N")
  count, limit = directory[28, 8].unpack("N2")
  size, type, _platform, shift = directory[36, 4].unpack("C4")
  raise "has a code directory without SHA-256" unless type == 2 && size == 32
  page = 1 << shift
  raise "is signed only in part" unless count == (limit + page - 1) / page
  count.times do |i|
    code = slice[i * page, [page, limit - i * page].min]
    next if OpenSSL::Digest::SHA256.digest(code) == directory[hashes + i * size, size]
    raise "was changed after it was signed"
  end
end

def check_signer(blobs)
  directory = blobs.fetch(0) { raise "has no code directory" }
  cms = blobs[0x10000]
  raise "is signed ad hoc, by nobody" if cms.nil? || cms.bytesize <= 8
  p7 = OpenSSL::PKCS7.new(cms[8..-1])
  flags = OpenSSL::PKCS7::NOVERIFY | OpenSSL::PKCS7::BINARY
  raise "has a signature that is not over its code directory" unless
    p7.verify([], OpenSSL::X509::Store.new, directory, flags)
  serial = p7.signers.first.serial
  subject = p7.certificates.find { |c| c.serial == serial }.subject.to_a.map { |k, v, _| [k, v] }.to_h
  raise "is signed by '#{subject["CN"]}', not by Developer ID team #{TEAM}" unless
    subject["OU"] == TEAM && subject["CN"].to_s.start_with?("Developer ID Application: ")
  team = directory[48, 4].unpack1("N")
  raise "names another team than #{TEAM}" unless directory[team..-1].unpack1("Z*") == TEAM
  raise "has no hardened runtime" if (directory[12, 4].unpack1("N") & RUNTIME).zero?
  directory
end

want, *files = ARGV
abort "usage: macho.rb <archs> <file>..." if files.empty?
files.each do |file|
  parts = slices(File.binread(file))
  archs = parts.map { |s| CPUS.fetch(s[4, 4].unpack1("V"), "unknown") }
  raise "holds '#{archs.join(" ")}', not '#{want}'" unless archs.sort == want.split.sort
  parts.each { |s| check_pages(s, check_signer(signature(s))) }
  puts "#{File.basename(file)}: #{want}, signed by Developer ID team #{TEAM}, hardened runtime"
rescue StandardError => e
  puts "::error::#{File.basename(file)} #{e.message}"
  exit 1
end
