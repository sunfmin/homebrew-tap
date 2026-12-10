class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.82"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.82/lightbox-0.1.82-macos-universal.tar.gz"
    sha256 "8ca7ad9105c1f9f2f6c6741e1621097172eede6ee6bf23096025d88743421ade"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.82/lightbox-0.1.82-linux-arm64.tar.gz"
      sha256 "5ba6fc8b7641f2fabf5044c198de4e88bbd42b3a52e72f9d8f0c34e0f47134fb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.82/lightbox-0.1.82-linux-x86_64.tar.gz"
      sha256 "ec3eaaa993d80fda586434829c5eeaccd7658978e221bbcee1baba0496965481"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
