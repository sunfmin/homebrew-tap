class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.86"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.86/lightbox-0.1.86-macos-universal.tar.gz"
    sha256 "5d48774163077853b49f58fe257767f0359d6107623122e9848f3b8a874f7145"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.86/lightbox-0.1.86-linux-arm64.tar.gz"
      sha256 "cc0bea79814cf522f384e4c6cf43582bd2ebd415f833da51e1247da12217a593"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.86/lightbox-0.1.86-linux-x86_64.tar.gz"
      sha256 "821cc6a94066f0473ad80bd737cb5ce2bdc9c68f869138349112b43182c1257f"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
