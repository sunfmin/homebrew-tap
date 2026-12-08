class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.60"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.60/lightbox-0.1.60-macos-universal.tar.gz"
    sha256 "9b6baabbb866d699106d45528cdb1039e218a7c8b9619d81d14eb5c96d27a91b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.60/lightbox-0.1.60-linux-arm64.tar.gz"
      sha256 "c7f3983c0457171ab8698b10d219bf15866722c556ead25cda09f73f5af9f015"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.60/lightbox-0.1.60-linux-x86_64.tar.gz"
      sha256 "841b7b4cd7fca65b5c718134112f623598eadfcf641ed6bf90a1f27f9a4825ed"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
