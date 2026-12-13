class MattpocockCli < Formula
  desc "An unofficial CLI for agents working with Matt Pocock's skills for design interviews, ticket planning and code review."
  homepage "https://github.com/sunfmin/mattpocock-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/mattpocock-cli-v0.1.0/mattpocock-cli-0.1.0-macos-arm64.tar.gz"
  sha256 "079caf4d0aeefe347eeba37cc997741d8b720fd6638eee5429a4539c2e236982"
  version "0.1.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "mattpocock-cli"
  end

  test do
    assert_equal "mattpocock-cli #{version}", shell_output("#{bin}/mattpocock-cli --version").strip
  end
end
