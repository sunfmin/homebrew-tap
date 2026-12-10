class TideCli < Formula
  desc "tide-cli: agent-cli for MoonBit, the rules and the generator of command-line tools read first by an AI agent"
  homepage "https://github.com/sunfmin/tide-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.32/tide-cli-0.1.32-macos-arm64.tar.gz"
  sha256 "31912e4bbbbbccb1f5b0cd638e8d6e421a60658d2306fc714bdce71d8b4ad891"
  version "0.1.32"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
