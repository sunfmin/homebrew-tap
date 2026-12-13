class MattpocockCli < Formula
  desc "An unofficial CLI for agents working with Matt Pocock's skills for design interviews, ticket planning and code review."
  homepage "https://github.com/sunfmin/mattpocock-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/mattpocock-cli-v0.1.3/mattpocock-cli-0.1.3-macos-arm64.tar.gz"
  sha256 "ddc4d4c3516cbedc1c727f017ec5c9b5fc73dc801c190653f51225b9080f45f1"
  version "0.1.3"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "mattpocock-cli"
  end

  test do
    assert_equal "mattpocock-cli #{version}", shell_output("#{bin}/mattpocock-cli --version").strip
  end
end
