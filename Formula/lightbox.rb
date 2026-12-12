class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.94"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.94/lightbox-0.1.94-macos-universal.tar.gz"
    sha256 "0fbc94d4ceaf5bf009607f7acc558e6d0f1dc2c454ef9c959bcd6975a7742f4a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.94/lightbox-0.1.94-linux-arm64.tar.gz"
      sha256 "a13525519bf1f0116ccda476c0646b2ad304a894bad64c4070d363185f35fce4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.94/lightbox-0.1.94-linux-x86_64.tar.gz"
      sha256 "d7109029c003651fd198a11b6e5184661cc7d1329868475db18c7364af393f07"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
