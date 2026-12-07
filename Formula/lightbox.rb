class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.55"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.55/lightbox-0.1.55-macos-universal.tar.gz"
    sha256 "5871eaef335953f456df7ecbf0a72ed6d8b220d5ae5b40ce7a735167d7bbfc8e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.55/lightbox-0.1.55-linux-arm64.tar.gz"
      sha256 "833481067b14d5f67ba842eb2ea12411c5ff7677a2ddbe2f5ade3fc42ac983d5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.55/lightbox-0.1.55-linux-x86_64.tar.gz"
      sha256 "c2b57b588870e47a4e458faf6c75c26534b9f0a02f2d254b006123273f94166c"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
