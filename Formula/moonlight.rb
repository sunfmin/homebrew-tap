class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.3/moonlight-0.1.3-macos-arm64.tar.gz"
  sha256 "d3b2139ffe4141e5235bb181fffb7672160457f83274000cc7dc8d90cf5eb791"
  version "0.1.3"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
