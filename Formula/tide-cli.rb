class TideCli < Formula
  desc "tide-cli: agent-cli for MoonBit, the rules and the generator of command-line tools read first by an AI agent"
  homepage "https://github.com/sunfmin/tide-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.5/tide-cli-0.1.5-macos-arm64.tar.gz"
  sha256 "55c78080e446c3a8a8e1eab705cc5a3dc1c9d3649a3965aeb4ba4991d5c2376c"
  version "0.1.5"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
