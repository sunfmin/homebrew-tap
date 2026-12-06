class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.17"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.17/lightbox-0.1.17-macos-universal.tar.gz"
    sha256 "4d16ab4a07755cb050f20d6a133dcabb2b08a163545e7019706e8b89965bc36b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.17/lightbox-0.1.17-linux-arm64.tar.gz"
      sha256 "cc21f8cae7a76a67565a3c8e4e4425740a279b7da9365a8456a9df430780c6f2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.17/lightbox-0.1.17-linux-x86_64.tar.gz"
      sha256 "8edf0371390d826432a82377ae3c4bc678a37113b9f427c5ac14bef7c3ee4576"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
