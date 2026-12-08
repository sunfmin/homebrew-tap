class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.58"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.58/lightbox-0.1.58-macos-universal.tar.gz"
    sha256 "51fa18fc56edd8447908f16cc071e927a3d0aca758629ccf2c7200531b2920e8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.58/lightbox-0.1.58-linux-arm64.tar.gz"
      sha256 "71769c2731519a12c998c0e8ae8539cb20bc7b380d41f9e838341029b5147f19"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.58/lightbox-0.1.58-linux-x86_64.tar.gz"
      sha256 "9e9c967b1c432ff529f9c28a8cc21d900884147bd8a95c3bd6f220fa7581eb6b"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
