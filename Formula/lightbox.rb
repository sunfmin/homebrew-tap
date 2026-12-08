class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.68"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.68/lightbox-0.1.68-macos-universal.tar.gz"
    sha256 "9d4bdd0bb2c1a0e08f7dfd0a611f56ebcc944427f1edfbeb192576a0cffc02c7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.68/lightbox-0.1.68-linux-arm64.tar.gz"
      sha256 "074644bfa830cd10f3d9c6eb0bc4f364acaec10c3e29ecac699dfb5e42fa90d0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.68/lightbox-0.1.68-linux-x86_64.tar.gz"
      sha256 "f54854c261d5b67d96e3c20457d1fb1dfd67298d507c26f1edbfe94d11f5a7ab"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
