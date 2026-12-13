class MattpocockCli < Formula
  desc "An unofficial CLI for agents working with Matt Pocock's skills for design interviews, ticket planning and code review."
  homepage "https://github.com/sunfmin/mattpocock-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/mattpocock-cli-v0.1.1/mattpocock-cli-0.1.1-macos-arm64.tar.gz"
  sha256 "9c9a8e88c96558d6744809ba5d1475937ccfcb190cf992ec9fb05ccd1463099c"
  version "0.1.1"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "mattpocock-cli"
  end

  test do
    assert_equal "mattpocock-cli #{version}", shell_output("#{bin}/mattpocock-cli --version").strip
  end
end
