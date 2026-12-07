class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.41"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.41/lightbox-0.1.41-macos-universal.tar.gz"
    sha256 "b79c17af1c73751136352bd827da6a235d06720a81391e59db8804459ac9a863"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.41/lightbox-0.1.41-linux-arm64.tar.gz"
      sha256 "86362498d5bb81e156c5cfbc7f78472679ef730612e5c34a2006a812b984b8d2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.41/lightbox-0.1.41-linux-x86_64.tar.gz"
      sha256 "38e468275aa119039655e1ba950408f7470caa8a35fd34bf818c8a44852c5a1d"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
