class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.91"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.91/lightbox-0.1.91-macos-universal.tar.gz"
    sha256 "a811c8586386d796d24ee63b40b1fa5333b38026a96f5de7607d3eeadbb1e21c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.91/lightbox-0.1.91-linux-arm64.tar.gz"
      sha256 "3c12e00cc26e6133a7819a5245a16b4f021c194a6d413e18cf7f60e1b360bc1f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.91/lightbox-0.1.91-linux-x86_64.tar.gz"
      sha256 "1af54a1d1bdee98c97213c0653912bb54d362d8d29b46644acf335589d314b53"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
