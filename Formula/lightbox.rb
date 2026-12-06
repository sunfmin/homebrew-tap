class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.20"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.20/lightbox-0.1.20-macos-universal.tar.gz"
    sha256 "f3693f9628557c798d775d856583fa567959ac09393eaae4c8d49b85212d0e7c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.20/lightbox-0.1.20-linux-arm64.tar.gz"
      sha256 "ea8fe33f774edc5f7579b844b75f49bec8537790d249cd35c5f9b2caada978d4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.20/lightbox-0.1.20-linux-x86_64.tar.gz"
      sha256 "e372b7236a0117c6f29dc50e22b7d169a8276b8fcd74a188c1f3bce3b95a4516"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
