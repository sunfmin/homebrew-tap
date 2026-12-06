class TideCli < Formula
  desc "tide-cli: agent-cli for MoonBit, the rules and the generator of command-line tools read first by an AI agent"
  homepage "https://github.com/sunfmin/tide-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.4/tide-cli-0.1.4-macos-arm64.tar.gz"
  sha256 "8faae09c1601ca87a42e9662a0269b56e1f65b90377ba0fb671711c0a5c5cc4e"
  version "0.1.4"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
