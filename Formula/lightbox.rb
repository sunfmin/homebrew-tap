class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.96"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.96/lightbox-0.1.96-macos-universal.tar.gz"
    sha256 "3d6d7c95af1bc4a44dcaace7fb3c3c9912572c6fb418d6ee534921e50d1e0fb7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.96/lightbox-0.1.96-linux-arm64.tar.gz"
      sha256 "d5bbc5c6a971e49adbbee0ca59160489fe36083d17e2c0794472842ea4039f08"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.96/lightbox-0.1.96-linux-x86_64.tar.gz"
      sha256 "d494b30c46a4cba69b0f4f3a7eeddc87011510f1e38c04dd8433835299b3b210"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
