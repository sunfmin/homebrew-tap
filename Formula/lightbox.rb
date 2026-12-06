class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.29"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.29/lightbox-0.1.29-macos-universal.tar.gz"
    sha256 "753603dad284a165cee758b574c9947772207d5d14131ae1ef4b9459f854928f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.29/lightbox-0.1.29-linux-arm64.tar.gz"
      sha256 "02c88ca1e4f432791d523a6ae330aa2bc9266a4641792704e955ab483ac4cb9d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.29/lightbox-0.1.29-linux-x86_64.tar.gz"
      sha256 "38b5fad689ec1bf6fb031cafd414d6627f174a775636b9716f8ddb84a3e4d296"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
