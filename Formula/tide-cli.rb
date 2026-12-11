class TideCli < Formula
  desc "tide-cli: agent-cli for MoonBit, the rules and the generator of command-line tools read first by an AI agent"
  homepage "https://github.com/sunfmin/tide-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.36/tide-cli-0.1.36-macos-arm64.tar.gz"
  sha256 "aaf75925d212294d7ea4774d76928f0e5fcb393d232eb0ef814272afc94d4017"
  version "0.1.36"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
