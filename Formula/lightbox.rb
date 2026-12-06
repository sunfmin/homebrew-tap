class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.22"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.22/lightbox-0.1.22-macos-universal.tar.gz"
    sha256 "8f4804acd8d7429dd55afb4fd95feb88a8fd2649b5e2aa9a914b72edb85eed67"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.22/lightbox-0.1.22-linux-arm64.tar.gz"
      sha256 "fe5da635a0253cdc64565759be26e11c1f49b5682508c5f6386fc009399eaa91"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.22/lightbox-0.1.22-linux-x86_64.tar.gz"
      sha256 "32d5fa435b8c908c8cd19ff5a5ddb3f56388d906e41d5e75f620a192cb6ba663"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
