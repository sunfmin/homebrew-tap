class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.111"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.111/lightbox-0.1.111-macos-universal.tar.gz"
    sha256 "9ec5cea63af76d0f0074fb86eeb4fe0c6fcd6bb5d4586c4ea527cb644b4aecd3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.111/lightbox-0.1.111-linux-arm64.tar.gz"
      sha256 "d24d3ee08abeae1700f77439c1ba541c7b26f3fdafd23686f402d907c2067713"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.111/lightbox-0.1.111-linux-x86_64.tar.gz"
      sha256 "3f3f63deb9c0e84a11063b87124db3a03e0c9c3d37b7a666656cf887e765feae"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
