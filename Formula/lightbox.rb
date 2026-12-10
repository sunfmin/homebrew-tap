class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.81"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.81/lightbox-0.1.81-macos-universal.tar.gz"
    sha256 "aedfeb0e9eae09d841d8dd59604f40ec946b33343d91df6ed8545318df6a0816"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.81/lightbox-0.1.81-linux-arm64.tar.gz"
      sha256 "cc161bf48b97193f8768d20eefdcb5e9ac5162101be877537366cc661106f054"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.81/lightbox-0.1.81-linux-x86_64.tar.gz"
      sha256 "d6957e85016892682d08d9b20af7c4fac317d4e3dc2f27fd67893cb7d807d877"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
