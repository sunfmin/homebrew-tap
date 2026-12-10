class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.79"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.79/lightbox-0.1.79-macos-universal.tar.gz"
    sha256 "5f9a1503125498ec91d9d05165d37ccf6e1ea44c861569d52dcf269d422a5304"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.79/lightbox-0.1.79-linux-arm64.tar.gz"
      sha256 "ceec5f53f039d760d1b5c3d1a97471c997ae0259889bd1fc33055d9a58a57d14"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.79/lightbox-0.1.79-linux-x86_64.tar.gz"
      sha256 "0f79363df3efe4d5859bc21028b9b48175836772dd9f27922a5d228cf2a22ae7"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
