class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.4"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.4/lightbox-0.1.4-macos-universal.tar.gz"
    sha256 "0c9394b221c1fb7687f013ce6c602285c7b5e7b67f7abb462f46146d51c443ea"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.4/lightbox-0.1.4-linux-arm64.tar.gz"
      sha256 "cef0ae509cc2d4eb1bddb75c51ab0f500bba149cea245d458ca448825dc49f10"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.4/lightbox-0.1.4-linux-x86_64.tar.gz"
      sha256 "6f78cd951828b6efbb85808078ef4d2f7d2f9e1b07fc8ec8783418f165544a82"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
