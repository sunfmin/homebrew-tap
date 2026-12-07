class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.53"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.53/lightbox-0.1.53-macos-universal.tar.gz"
    sha256 "ca2aede4684f4130ba4caa8988bf23892201caafc4c8a82b38c2bc85f6532807"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.53/lightbox-0.1.53-linux-arm64.tar.gz"
      sha256 "74f3f16638518965fdc46e60b395cbe09bf3c7be0eab93c7b3e24aef9cb787e3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.53/lightbox-0.1.53-linux-x86_64.tar.gz"
      sha256 "fdb7e725bd32fb9a9299e9a289b50926b1f66b997b6ea8735f635049825cfa52"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
