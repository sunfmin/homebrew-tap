class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.10"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.10/lightbox-0.1.10-macos-universal.tar.gz"
    sha256 "d49596e06c6ef0fa99d26cc6389f08b8d0ced8d53494a023440f934aa232baf2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.10/lightbox-0.1.10-linux-arm64.tar.gz"
      sha256 "18c524eaae1d1dc05b7341037f35c577e98fc392b2811897dc34be91b18c86b9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.10/lightbox-0.1.10-linux-x86_64.tar.gz"
      sha256 "83eaed2b67ce825223833426ea8c58f6a9c40bfb490d5dc4775eb1d9cff79591"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
