class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.8/moonlight-0.1.8-macos-arm64.tar.gz"
  sha256 "14fc1a252fdfc6a2c4b28718fac42f94204accc44f06fcb41242833eb138faa2"
  version "0.1.8"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
