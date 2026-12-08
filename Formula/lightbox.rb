class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.57"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.57/lightbox-0.1.57-macos-universal.tar.gz"
    sha256 "40aa6401cdab49aabaa0cf276af01a2d964fed2ed2e837eb3cb41288f0646096"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.57/lightbox-0.1.57-linux-arm64.tar.gz"
      sha256 "42b56b1aeb4cd12095af0a89eda636f898f18a4125d15418f55377a1da2cf367"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.57/lightbox-0.1.57-linux-x86_64.tar.gz"
      sha256 "506eb03a11ee944a1f3c99498ebd8abcef44c8aca6b988a8292a1d2de50755ed"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
