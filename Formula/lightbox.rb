class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.14"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.14/lightbox-0.1.14-macos-universal.tar.gz"
    sha256 "af4cf9092a8684e6997cccd1df54194159b9683298e595ffa04d6afafd963e01"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.14/lightbox-0.1.14-linux-arm64.tar.gz"
      sha256 "eefcfd1e777df20e62a86d85de028b6d5008d246528a565a9660956da4683d9b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.14/lightbox-0.1.14-linux-x86_64.tar.gz"
      sha256 "a65228a8e13d607b236f0588b9e448d11b10a488a5c1b6814ae597bd566f07f3"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
