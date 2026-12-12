class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.99"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.99/lightbox-0.1.99-macos-universal.tar.gz"
    sha256 "c3d2d4234983a74bf596b10e89c2e14d94a3dfd29eef1a89c8f5a84985e095aa"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.99/lightbox-0.1.99-linux-arm64.tar.gz"
      sha256 "24d8b39749af958344b31ca41bc39a60085a982aaee6da21efe4547d5171afc4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.99/lightbox-0.1.99-linux-x86_64.tar.gz"
      sha256 "d1a39b4163f676f53505356942d748142b6b6f922ea860281c00f44e7e37678a"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
