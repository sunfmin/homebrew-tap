class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.114"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.114/lightbox-0.1.114-macos-universal.tar.gz"
    sha256 "3663be13e4af28d81c2257622a36f66fcc930e9e561c659522039b48ff3509b3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.114/lightbox-0.1.114-linux-arm64.tar.gz"
      sha256 "9dc80323423d2baf0264429a470c8e19bb9290b178a0e93a2b3a609c0c80715f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.114/lightbox-0.1.114-linux-x86_64.tar.gz"
      sha256 "c08e44f31d8a1f81a8d251612608149bb8d64723c78a37644db6e3ba36b443b3"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
