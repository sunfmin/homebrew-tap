class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.39"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.39/lightbox-0.1.39-macos-universal.tar.gz"
    sha256 "d429070ae8338673987291bc11a1985ae702dccc9a74ed662aeb4d62056f8116"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.39/lightbox-0.1.39-linux-arm64.tar.gz"
      sha256 "12ed54e7bb4679d326c25c27ec6988015504bb70dd304ce7663a507f56a766cb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.39/lightbox-0.1.39-linux-x86_64.tar.gz"
      sha256 "105a2b0c56c2210696a3aae126e2f67dc8e346d96ac8b84a7140e1aa061f3ef2"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
