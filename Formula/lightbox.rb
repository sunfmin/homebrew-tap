class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.66"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.66/lightbox-0.1.66-macos-universal.tar.gz"
    sha256 "42536617fe847c7a502bcdcc9ba37a5cfa1c25d0cf91515d8b461654b20e452c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.66/lightbox-0.1.66-linux-arm64.tar.gz"
      sha256 "b467d1cc837e4d33d17a7299b0f8e479b6c15dfcc56e2779cb87e63e81e5c35f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.66/lightbox-0.1.66-linux-x86_64.tar.gz"
      sha256 "08af812a603f7fdf7564c9fedd013d81688625e1a51ab8622b224217730cf8bd"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
