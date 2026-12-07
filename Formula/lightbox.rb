class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.48"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.48/lightbox-0.1.48-macos-universal.tar.gz"
    sha256 "6af5bad52112b20b078e1f8a91b663c6a4644e2683647b86c3a164db61b71a2a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.48/lightbox-0.1.48-linux-arm64.tar.gz"
      sha256 "6213819201915d7989c77684845f8c1fb0d6af15e2fb77bbf826fff0c11c6337"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.48/lightbox-0.1.48-linux-x86_64.tar.gz"
      sha256 "62b99e18972f7d80a5c21a910275ca77c4e3331e3bb0acf98ddfa4fbc3d4234f"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
