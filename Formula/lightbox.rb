class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.16"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.16/lightbox-0.1.16-macos-universal.tar.gz"
    sha256 "535e96e53f912bb4f24f71cdec1fd2a3addf52eca4e9859fde6b35e634e5d05d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.16/lightbox-0.1.16-linux-arm64.tar.gz"
      sha256 "14a77033f2051d2effb61c569a709a254c6036bdb263e96ccfb89f516a33f95a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.16/lightbox-0.1.16-linux-x86_64.tar.gz"
      sha256 "3c13b7be2a86b282d5bc27a5b8d1e0b7f5f4cc56c0782f6952757462db224167"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
