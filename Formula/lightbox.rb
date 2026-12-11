class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.90"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.90/lightbox-0.1.90-macos-universal.tar.gz"
    sha256 "99cef96c7cfed771e503b420fd598a9c47fa777c545452d3dcc803c27df495b2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.90/lightbox-0.1.90-linux-arm64.tar.gz"
      sha256 "b3b8f13fe67c3101903007890b36c3d060944d78709294b63f6e7be3be46a6e0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.90/lightbox-0.1.90-linux-x86_64.tar.gz"
      sha256 "cdf3ea6863b970b635bf59575e828d80e68e3ea494e62e4f89968a919eefb8f0"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
