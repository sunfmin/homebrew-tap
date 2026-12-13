class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.9/moonlight-0.1.9-macos-arm64.tar.gz"
  sha256 "c95b9543e5d4368f0de982eb7b21ea8f15bf0f5af497ce804dce978df16694d5"
  version "0.1.9"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
