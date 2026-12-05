class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.9"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.9/lightbox-0.1.9-macos-universal.tar.gz"
    sha256 "c30451c42b96a31b87dc0a36faa0b5b3b784abfec6869ff05f318d12aa621b47"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.9/lightbox-0.1.9-linux-arm64.tar.gz"
      sha256 "7e5afce0305bca9edabe807c2e2f7ba00c5f112109d6791a202a470f518b18bd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.9/lightbox-0.1.9-linux-x86_64.tar.gz"
      sha256 "62b1964404b19017faff1661e9aa86ab0e985fe375313163b933b29af2a123bb"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
