class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.44"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.44/lightbox-0.1.44-macos-universal.tar.gz"
    sha256 "dbe429a185d7273958b1eafbf487bbeb04347dbb3fb4302219c804bd3a710b80"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.44/lightbox-0.1.44-linux-arm64.tar.gz"
      sha256 "9df4f71707d8df07c25daeb635e9d0d7080b8346230987eff1c9b87b8157f8e5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.44/lightbox-0.1.44-linux-x86_64.tar.gz"
      sha256 "056edb580a5824a4e50e9c74ce515c25eee8b3ac3349aac50978e0bd4437b266"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
