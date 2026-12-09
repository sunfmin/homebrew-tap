class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.75"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.75/lightbox-0.1.75-macos-universal.tar.gz"
    sha256 "2aaab905ec6ac75a15b67d7e2f0ec143a6da075d3266b7ad22c723a300b67b2b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.75/lightbox-0.1.75-linux-arm64.tar.gz"
      sha256 "2cf90f8652549c7458f18cb16a7fba31204ac4f0d19f349345f1f38707fa2abc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.75/lightbox-0.1.75-linux-x86_64.tar.gz"
      sha256 "de7ae7507a2064ef5bf2411123d1416beadf550853366d2f31ac51fb182e095f"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
