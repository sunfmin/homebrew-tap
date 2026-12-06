class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.19"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.19/lightbox-0.1.19-macos-universal.tar.gz"
    sha256 "aaa24bebcba0d03ba0ba723b55d0036a03c64aeb8008dcde13a7ac970126830f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.19/lightbox-0.1.19-linux-arm64.tar.gz"
      sha256 "aa21530c54ea1dc0c693a6a0a836112b0a5e6e3a00aac39f5e9b9547d057edbc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.19/lightbox-0.1.19-linux-x86_64.tar.gz"
      sha256 "8e48e94ef9b1903ba6a282fec5664bb276dcc4c1b39b5bc3143cf0f1842efe05"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
