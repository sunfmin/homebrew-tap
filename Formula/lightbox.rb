class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.46"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.46/lightbox-0.1.46-macos-universal.tar.gz"
    sha256 "3ebe2798cce5e0e5c36cc32e4a6e4d7bff4601948f100fcb379ac3f5ff0ec208"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.46/lightbox-0.1.46-linux-arm64.tar.gz"
      sha256 "f39a5c1d03a825ce0792c3972c81e78d3a049d2073e6b5798c2557698ee64ba0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.46/lightbox-0.1.46-linux-x86_64.tar.gz"
      sha256 "ceb54468209ae2de67d4f2ff6aca39e1c9d7e2e09c3655d16da4ddb6dfa8a978"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
