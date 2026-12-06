class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.32"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.32/lightbox-0.1.32-macos-universal.tar.gz"
    sha256 "2c312599cbc69ca684aee779d2c0d71a442d79c6a0e479597e6fc7c3ae359a29"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.32/lightbox-0.1.32-linux-arm64.tar.gz"
      sha256 "47770f1a61eaa65fe0bca507ee0e41f3ad8cbce48ff704312d15c583102c7ec3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.32/lightbox-0.1.32-linux-x86_64.tar.gz"
      sha256 "cfc290ced021c17d8d8d2d16ce5517ade9f133557abec91c1b251c0cb2169e82"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
