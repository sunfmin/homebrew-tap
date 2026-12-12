class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.103"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.103/lightbox-0.1.103-macos-universal.tar.gz"
    sha256 "82c03f7d397f617ffa66956c5747b250ed1e56ce72225ced252c49f8a388b907"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.103/lightbox-0.1.103-linux-arm64.tar.gz"
      sha256 "4f44f619d01fefc97eb4847d20159747515683ee82a4dd3fa7110a8832fcee96"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.103/lightbox-0.1.103-linux-x86_64.tar.gz"
      sha256 "c1e5214fc6d2ebab6848887cc487d94e738d86bc216d9629f95c37519836cc4a"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
