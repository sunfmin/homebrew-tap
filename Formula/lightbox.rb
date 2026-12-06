class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.27"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.27/lightbox-0.1.27-macos-universal.tar.gz"
    sha256 "3a2e0e6ca62d8f2245ca4a2f88369d6a17ec6559a0e9d52e0c8a8b9eb79c8050"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.27/lightbox-0.1.27-linux-arm64.tar.gz"
      sha256 "c6066ed8d9a7464e3ef056385a2d8899407f1f72090b29f685f4c4874e4f4c1e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.27/lightbox-0.1.27-linux-x86_64.tar.gz"
      sha256 "33d6321bb1d38e0337c1fedc7dfbd488eebb698b5794214512c5ccf98ced0b92"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
