class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.115"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.115/lightbox-0.1.115-macos-universal.tar.gz"
    sha256 "2ac8a8b5bae78d019ad1d9818436fc21872611b5708b7bcd6d08384ec45361b8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.115/lightbox-0.1.115-linux-arm64.tar.gz"
      sha256 "cc0f4f1917f27b5337f78ae3bd7d06265f271cc872d089960bbdbe79dddd6516"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.115/lightbox-0.1.115-linux-x86_64.tar.gz"
      sha256 "4db0e2d3ea8bf29b4e350d7eea40346cd8a42a88ced733d80296524d8c0a2fa9"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
