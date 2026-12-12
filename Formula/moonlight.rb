class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.2/moonlight-0.1.2-macos-arm64.tar.gz"
  sha256 "0d707d919c3ba886abd73eeed1ab2ffec8e4c9d5e52d63140ae13c772f97ffec"
  version "0.1.2"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
