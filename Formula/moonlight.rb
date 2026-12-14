class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.13/moonlight-0.1.13-macos-arm64.tar.gz"
  sha256 "5eda553a80df7400a2a6470ac56d18c7522c1300be6d06c81a4deb4b00f7ca3b"
  version "0.1.13"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
