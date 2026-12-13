class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.4/moonlight-0.1.4-macos-arm64.tar.gz"
  sha256 "d44248a5bb8865389dc6879ad0d18b4aacccab35805b13615ca88aa58ad1f890"
  version "0.1.4"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
