class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.71"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.71/moontractor-0.1.71-macos-arm64.tar.gz"
    sha256 "1acd76e460bbc72b51c9f3aa22872f5231dd9726520825a6939e0aaaf7827f9b"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.71/moontractor-0.1.71-linux-arm64.tar.gz"
      sha256 "405c4160fad798c51a223937c31df143b92d515aa9f5ea769e964cf7a058498e"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.71/moontractor-0.1.71-linux-x86_64.tar.gz"
      sha256 "044ebddf5328317ef6d0eedecbce715957ce7778be502102a91f3d62a6b05807"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
