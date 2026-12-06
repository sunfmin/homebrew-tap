class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.30"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.30/lightbox-0.1.30-macos-universal.tar.gz"
    sha256 "8f81ab3cd761667830815d40dcc926842c4253f31e5e4c95926eb69881f4e462"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.30/lightbox-0.1.30-linux-arm64.tar.gz"
      sha256 "a16dd14e3368ca468a0c3dc4701a389b076f2364009b34952be59a606a7c687c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.30/lightbox-0.1.30-linux-x86_64.tar.gz"
      sha256 "62b82a77760b1b6130b7b7d2a7367ffb43fe0ec80037ea925e60923a2a3b844a"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
