class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.45"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.45/lightbox-0.1.45-macos-universal.tar.gz"
    sha256 "b9f37d22efa02431a4e5d7f742e93e7905b452740f277bd6c854f7800af82c03"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.45/lightbox-0.1.45-linux-arm64.tar.gz"
      sha256 "8e6fea26ad49e92089bc606d4196b142e4589f38bbd9325815efb203bdf3b15b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.45/lightbox-0.1.45-linux-x86_64.tar.gz"
      sha256 "01462c38dfb3f4c944915bd0fc78099ccf1c27cff281fb2eee8045227b771def"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
