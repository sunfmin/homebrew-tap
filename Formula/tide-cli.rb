class TideCli < Formula
  desc "tide-cli: agent-cli for MoonBit, the rules and the generator of command-line tools read first by an AI agent"
  homepage "https://github.com/sunfmin/tide-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.33/tide-cli-0.1.33-macos-arm64.tar.gz"
  sha256 "884e06c0fcd1324985bf1026384f057f8bb0bb6bf7b1afaaf6c251b2c2c88e8b"
  version "0.1.33"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
