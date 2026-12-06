class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.26"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.26/lightbox-0.1.26-macos-universal.tar.gz"
    sha256 "bee7c40542d4eb9db6a02d45196a952d70b23112d82a6d9dd2ad94ebdd4754d2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.26/lightbox-0.1.26-linux-arm64.tar.gz"
      sha256 "b2d4c3dae3a1b67c6a50e2a282219c2537a55ec9e256054087a14c74c50d38d1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.26/lightbox-0.1.26-linux-x86_64.tar.gz"
      sha256 "74c6ff3b36b4dc9491dc68556d8a793a8759b956de633c48677f776231a021d1"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
