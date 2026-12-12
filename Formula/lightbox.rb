class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.102"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.102/lightbox-0.1.102-macos-universal.tar.gz"
    sha256 "43513e71e5e5886ab0cf01890aac0181e4d7664de7d566132ac84b6e420d907d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.102/lightbox-0.1.102-linux-arm64.tar.gz"
      sha256 "d44ee152a2e1ae6a0c04421e4ebb74edaa0554be251fbeb67bc7e1b3b64f3a2f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.102/lightbox-0.1.102-linux-x86_64.tar.gz"
      sha256 "7f75462109032d6ccc6d811b14e8e05c3562b5ce84e0d2f726d61d1717ec7bb4"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
