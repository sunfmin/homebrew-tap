class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.50"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.50/lightbox-0.1.50-macos-universal.tar.gz"
    sha256 "c7be97163266bed73db7e0fec37b9554a58a198676c7b7472acc100a6d659ffd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.50/lightbox-0.1.50-linux-arm64.tar.gz"
      sha256 "6d4514a8b8efd13569b0c7bf4fb2ed834ed34152ea726522d3dd2083334e8a89"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.50/lightbox-0.1.50-linux-x86_64.tar.gz"
      sha256 "6aad3294de94bcaaddc67a755fc3bb5dd97fe6c319c2008b6ad07f8c4ccb7d26"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
