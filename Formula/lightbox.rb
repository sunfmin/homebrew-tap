class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.56"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.56/lightbox-0.1.56-macos-universal.tar.gz"
    sha256 "983b2ca71998abeb5e4541abc1b1295917f0f437ba419bdc6b18162256d8be34"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.56/lightbox-0.1.56-linux-arm64.tar.gz"
      sha256 "4761a56335dfeaba5ddceed739ca04a1f51e9792c0d3b2cf7c5c7615a217c50b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.56/lightbox-0.1.56-linux-x86_64.tar.gz"
      sha256 "cbb50d817b71c920a2e72fd8ba8f7ef1887bd10bc6a74571960839f541b907e9"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
