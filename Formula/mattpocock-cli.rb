class MattpocockCli < Formula
  desc "An unofficial CLI for agents working with Matt Pocock's skills for design interviews, ticket planning and code review."
  homepage "https://github.com/sunfmin/mattpocock-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/mattpocock-cli-v0.1.2/mattpocock-cli-0.1.2-macos-arm64.tar.gz"
  sha256 "91059f76b76db991ca118b43791c055146f64cd4470e4f281fa43d2e95096564"
  version "0.1.2"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "mattpocock-cli"
  end

  test do
    assert_equal "mattpocock-cli #{version}", shell_output("#{bin}/mattpocock-cli --version").strip
  end
end
