class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.11"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.11/lightbox-0.1.11-macos-universal.tar.gz"
    sha256 "c9138bf4cbc7038e12df4c775868b382e38740f28f0e236cbceea793e441b0c2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.11/lightbox-0.1.11-linux-arm64.tar.gz"
      sha256 "e52b043355b532c82c0cd2d7588e579d26197f4e94d504d7755e8b859e6538dd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.11/lightbox-0.1.11-linux-x86_64.tar.gz"
      sha256 "791f6cb30bade9c1cd7163261cc7c8530eecec1ff445f5576491c148fdff861e"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
