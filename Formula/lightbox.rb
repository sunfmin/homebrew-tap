class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.116"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.116/lightbox-0.1.116-macos-universal.tar.gz"
    sha256 "765f7318dde80df192cd470a389cb9d3b8f0740306a59d9e79993c65c4f415dd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.116/lightbox-0.1.116-linux-arm64.tar.gz"
      sha256 "ffa5ad4e9443f734a219c6785ee7a28027149534fdfba4a189e657c310c49636"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.116/lightbox-0.1.116-linux-x86_64.tar.gz"
      sha256 "e201024656d8b6517a844f4ee75c01082689f8527c17e6234b90a9fe213641d3"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
