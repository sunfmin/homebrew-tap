class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.47"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.47/lightbox-0.1.47-macos-universal.tar.gz"
    sha256 "ce79f4e46d64955d6f3e8a95d60855f7e1c303ec077188f665558ff3d5d755b4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.47/lightbox-0.1.47-linux-arm64.tar.gz"
      sha256 "ac5ba601e4eb188b8d82072373990782175a811e83183c6871fa5831951f327f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.47/lightbox-0.1.47-linux-x86_64.tar.gz"
      sha256 "22e50a70af828c715225e6c15d25cc10b81389da85b69b1f4590be6c1eef3399"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
