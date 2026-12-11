class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.83"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.83/lightbox-0.1.83-macos-universal.tar.gz"
    sha256 "091f464e17822f1abe4f6f8b7de2df60e8d383c1bdd08de2bbaafd5151804c6b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.83/lightbox-0.1.83-linux-arm64.tar.gz"
      sha256 "4b7d0f4c27919589db664c0fe9db7d967b5f384fa44c5a12f639855dbace3a97"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.83/lightbox-0.1.83-linux-x86_64.tar.gz"
      sha256 "a24e82c82f2a82161e4007a2952a954378ea1ed0a3200025c30824da41808e21"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
