class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.1/moonlight-0.1.1-macos-arm64.tar.gz"
  sha256 "d37e2893223a2f8b2856b3df2bd5fa0819fa57dc950b636f56ce2d89a8cd3663"
  version "0.1.1"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
