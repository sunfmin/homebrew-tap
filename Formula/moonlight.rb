class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.5/moonlight-0.1.5-macos-arm64.tar.gz"
  sha256 "da83d0a57ae57d85b449c93971561d9164bb08c277078bf9f3f95aa93366e496"
  version "0.1.5"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
