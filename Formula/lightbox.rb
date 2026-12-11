class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.84"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.84/lightbox-0.1.84-macos-universal.tar.gz"
    sha256 "df552872d0f5aea8b99bb83f2e19abbd7811cf06703a25c2d2f3d979a1c88adf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.84/lightbox-0.1.84-linux-arm64.tar.gz"
      sha256 "7ea2aedfb95de93236abfa4334258bb8d104d6586b97ae47417de5f3899b4425"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.84/lightbox-0.1.84-linux-x86_64.tar.gz"
      sha256 "a7d6880e0fdd6e0ca82e4227e242026a92e42d3c2cbe2bcf2a6d978d8e455936"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
