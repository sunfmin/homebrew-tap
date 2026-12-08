class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.67"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.67/lightbox-0.1.67-macos-universal.tar.gz"
    sha256 "a8910bcb854a5729fe3d5e552ad6c0c3a812c216b1df7497258125b5d4a1c6e6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.67/lightbox-0.1.67-linux-arm64.tar.gz"
      sha256 "34fef50f44beaf25b223fa1826f063e223d79da6cf6f58d96cb0fd25eb0a5971"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.67/lightbox-0.1.67-linux-x86_64.tar.gz"
      sha256 "83d6d9fa628deaa38de93d186fe9a7d93eba6bdf4bbfb33781bf2a922ee38103"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
