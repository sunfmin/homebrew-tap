class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.6/moonlight-0.1.6-macos-arm64.tar.gz"
  sha256 "c6dc8c72c15256ecaa06570d45bca0202a47ba973f1877c12da675e76e7ec0cc"
  version "0.1.6"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
