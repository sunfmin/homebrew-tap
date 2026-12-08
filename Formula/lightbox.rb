class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.64"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.64/lightbox-0.1.64-macos-universal.tar.gz"
    sha256 "65cc226edea6d3815a2a44fe3eb8afd2cc53ec92deb2c618b7a4135c9d307f24"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.64/lightbox-0.1.64-linux-arm64.tar.gz"
      sha256 "ffa07d592baa3b395034f70e6bed409fefe5f70ddb5eb9c5e19ab5af26210c5f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.64/lightbox-0.1.64-linux-x86_64.tar.gz"
      sha256 "37d901d4d9101f754560d09a6e35fcc4a30de31c43754e7b4a07d9799c75f458"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
