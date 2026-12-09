class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.73"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.73/lightbox-0.1.73-macos-universal.tar.gz"
    sha256 "b260dce5a0d545892835ea299a9e9ee36524978760b1892d2f55fc870f46436a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.73/lightbox-0.1.73-linux-arm64.tar.gz"
      sha256 "31692cfbb5009e61a34f1d72c80b6c2aa7758a6c100944a60883aee1129e7fa6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.73/lightbox-0.1.73-linux-x86_64.tar.gz"
      sha256 "959e446cbdb1ca405f1dd07ea27489acf48a675c4fc5cdbb4a85ecd551b6a0c0"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
