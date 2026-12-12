class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.108"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.108/lightbox-0.1.108-macos-universal.tar.gz"
    sha256 "b25b84b1e19172d3b88e111e5697692513e4373cd71a3b79a1cf248a906ea490"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.108/lightbox-0.1.108-linux-arm64.tar.gz"
      sha256 "5dca35387dac106f895ca6ad3e9f5401cbca19ab3232035b7504533e5bd7ff11"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.108/lightbox-0.1.108-linux-x86_64.tar.gz"
      sha256 "0e3bcafd9039f4c8ae58c6999505d3032997d46c5039c288966b26637ab7f24a"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
