class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.13"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.13/lightbox-0.1.13-macos-universal.tar.gz"
    sha256 "c2d1fd187878fb39b55c15832a14614b945ac67c768014fef3b15278252b0891"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.13/lightbox-0.1.13-linux-arm64.tar.gz"
      sha256 "38de21c525906a5b3050c126af46b2f1752a2941599cc026501a92ed37f512a0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.13/lightbox-0.1.13-linux-x86_64.tar.gz"
      sha256 "8899b430daf2d4f02e80b9f1953dc066ba02debbf55612df74c9342c18d3d407"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
