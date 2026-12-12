class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.93"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.93/lightbox-0.1.93-macos-universal.tar.gz"
    sha256 "13ac6ba80adf2de1b63aae4a301bd4326a7bdbdf4fa942d6d342f4024d8fee67"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.93/lightbox-0.1.93-linux-arm64.tar.gz"
      sha256 "6279d3f6e26a82b1c3e36b513ac3f336fe4ebc6933e23d8adbaf8a6a91c60232"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.93/lightbox-0.1.93-linux-x86_64.tar.gz"
      sha256 "43e038fcb38828245c820a12d17bfca377f8182a94e7fb42ada5e57da06296a9"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
