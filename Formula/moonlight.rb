class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.10/moonlight-0.1.10-macos-arm64.tar.gz"
  sha256 "9e80f606dace661985931a8383c4132470a053136d3896d9a1b4d98dc0dcb9e0"
  version "0.1.10"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
