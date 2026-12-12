class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.97"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.97/lightbox-0.1.97-macos-universal.tar.gz"
    sha256 "4cd9e3682aff06b94930ac9c326371357c17f371c44588109a9c5d9bf090aeb9"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.97/lightbox-0.1.97-linux-arm64.tar.gz"
      sha256 "c984a9cbdfd411e58146e424b9e4aff4ecc5113f39476799ca72d6937e23c9db"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.97/lightbox-0.1.97-linux-x86_64.tar.gz"
      sha256 "113a8364e7bc204cc12d22581fbefed2b26977e8273ef60a6bb707366d721418"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
