class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.37"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.37/lightbox-0.1.37-macos-universal.tar.gz"
    sha256 "64f8ba0a9c92190fb811e206491e5c03db6cf4139e755377d9896f01569c1974"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.37/lightbox-0.1.37-linux-arm64.tar.gz"
      sha256 "06f6180d407caec096b8a698affd7074798e6fe5e58c8501af52234560a860c1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.37/lightbox-0.1.37-linux-x86_64.tar.gz"
      sha256 "65780b6cd53c3603ceaecb52948896f506e340ac400c23fc313bc27df8b0d18b"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
