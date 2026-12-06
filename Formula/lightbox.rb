class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.21"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.21/lightbox-0.1.21-macos-universal.tar.gz"
    sha256 "edff64864c600bdfd8ba61e8d8d54e95637ff5fbb261a427dc56b9ce39fbd80d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.21/lightbox-0.1.21-linux-arm64.tar.gz"
      sha256 "17642a1a3f4cd2a26c42920664e21d9cee0e7ab0a8abdefcd8b2e84634c01289"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.21/lightbox-0.1.21-linux-x86_64.tar.gz"
      sha256 "8bd03ed07efdc074db8d6a519acc9ef23a7051198f97e3e96e9f7397fac3b103"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
