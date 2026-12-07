class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.54"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.54/lightbox-0.1.54-macos-universal.tar.gz"
    sha256 "72e0bbf6fd5dee367124de248dd31231c3bf339c82cad3ae9f069722348b38ad"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.54/lightbox-0.1.54-linux-arm64.tar.gz"
      sha256 "d283637cd5b3323edc710d30c0309ad275beea12d24829f00293e9b20d6a599d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.54/lightbox-0.1.54-linux-x86_64.tar.gz"
      sha256 "7556b34d1bf4e47d6cb8705fa13034148e4b1f42b851324c4398c3b8eced35a2"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
