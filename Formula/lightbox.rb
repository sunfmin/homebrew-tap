class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.28"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.28/lightbox-0.1.28-macos-universal.tar.gz"
    sha256 "69b8b9b569b34e24d5c7cff7825baef787729f64a21ff9ebb75f1d01bdc5bf62"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.28/lightbox-0.1.28-linux-arm64.tar.gz"
      sha256 "620f07254af56dc005d82fd6731a54276ccf59e0e58ee3a29bee643710ab8f93"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.28/lightbox-0.1.28-linux-x86_64.tar.gz"
      sha256 "915d4aa72a0ef7835cbaef3198dfd5022f43b94cc094853ba21c168cc6032c35"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
