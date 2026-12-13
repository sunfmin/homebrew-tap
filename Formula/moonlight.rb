class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.11/moonlight-0.1.11-macos-arm64.tar.gz"
  sha256 "01e25120d284b7ea13807f49c87ed9e6e371bf0b361dc813b4eaffdba1422083"
  version "0.1.11"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
