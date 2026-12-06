class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.18"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.18/lightbox-0.1.18-macos-universal.tar.gz"
    sha256 "65ba272f13bca25f02ecb831f8c4a0b7b256fe15c12865ff29c143710bc2c7d1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.18/lightbox-0.1.18-linux-arm64.tar.gz"
      sha256 "7781200ab87f23a69ab21f69d1d94c81f8042a0db0f7aa5de57e040413a18127"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.18/lightbox-0.1.18-linux-x86_64.tar.gz"
      sha256 "bb5b4dcf443c28c48c218ea33327daad7ba7591f26a90ecf8003d7694fc1b263"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
