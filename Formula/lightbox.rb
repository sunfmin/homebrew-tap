class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.52"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.52/lightbox-0.1.52-macos-universal.tar.gz"
    sha256 "68624b2e82f311dc5284b98fbe214f9cd7c8c3edbe290fb08dbb567e53456d0c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.52/lightbox-0.1.52-linux-arm64.tar.gz"
      sha256 "6c771f5f2269c173bc1efbda8536f4336efd06d337fe4327b22735d8a9550273"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.52/lightbox-0.1.52-linux-x86_64.tar.gz"
      sha256 "e38e4e748eb756bfa47381bbbc84831ff0d801751886b8b7fb27b4a6fccb36c9"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
