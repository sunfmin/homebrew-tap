class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.92"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.92/lightbox-0.1.92-macos-universal.tar.gz"
    sha256 "2fa65be3774ce7e37ebff5c534da50f1d4a2a0288eeaa2cd0f71f62334167fbf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.92/lightbox-0.1.92-linux-arm64.tar.gz"
      sha256 "35ca6775f79ff020f6724a5feb28152c38a207313fab287100154fb1af9871fd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.92/lightbox-0.1.92-linux-x86_64.tar.gz"
      sha256 "be0e0eb9e2f60d3d3e48de7c4aaccd40e6d0a9de8b39ebd7efd9cd47a076bbf3"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
