class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.87"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.87/lightbox-0.1.87-macos-universal.tar.gz"
    sha256 "72225d7c93a537073e5c74efb28eaab44372d879a71cbfe79ccb4f75a8d00885"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.87/lightbox-0.1.87-linux-arm64.tar.gz"
      sha256 "3602f96ed0cca6cc3b1e01e684ed1295ea58797faf945ef447009e11b5015fbf"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.87/lightbox-0.1.87-linux-x86_64.tar.gz"
      sha256 "e9dbf9775d026d618601e1c8a9b9b4ae2b5de1467db33257191f895a4210d167"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
