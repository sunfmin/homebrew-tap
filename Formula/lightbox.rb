class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.77"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.77/lightbox-0.1.77-macos-universal.tar.gz"
    sha256 "5dfa7381e18a5a9e8f71687742373ea89eccafa3ad80e2ce53017a3eb30d9afd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.77/lightbox-0.1.77-linux-arm64.tar.gz"
      sha256 "b33334e53449ecfae8ccbb07bd7d6d24761e8c97da8689ca0bc3226bf53d2ee8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.77/lightbox-0.1.77-linux-x86_64.tar.gz"
      sha256 "62bdb9b0e947d4b4e41b75f43e16de846b4fd12668256d029f40e3de1bd1b011"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
