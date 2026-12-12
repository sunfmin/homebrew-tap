class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.107"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.107/lightbox-0.1.107-macos-universal.tar.gz"
    sha256 "9b398df86aa64847187cc30c91b45039b2ac17f0cc9f75fec07c6b2548f29f19"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.107/lightbox-0.1.107-linux-arm64.tar.gz"
      sha256 "721e1d01f0083bb3d546a5ce5e6cad39e8ccda67b25b2d51af15dd7e3fbc4c7a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.107/lightbox-0.1.107-linux-x86_64.tar.gz"
      sha256 "5328aba23eabbe3955afc50b7a307ace9d30651dff8dcaf2dfffff68447a3934"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
