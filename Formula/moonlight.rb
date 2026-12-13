class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.7/moonlight-0.1.7-macos-arm64.tar.gz"
  sha256 "0a03651f0aa7771bffd8f9a4b41a235c1bf03e606828c7beaf0e18ae61f6ff48"
  version "0.1.7"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
