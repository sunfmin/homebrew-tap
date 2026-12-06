class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.36"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.36/lightbox-0.1.36-macos-universal.tar.gz"
    sha256 "24027c20ad12d3b35aaa7cfeed5a6c7621bedc7851ffbba259604a85fb130d52"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.36/lightbox-0.1.36-linux-arm64.tar.gz"
      sha256 "1239a129e9ff7689192227e258fe0f3b841fbdd0edf8d7278ab88155ea0552e4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.36/lightbox-0.1.36-linux-x86_64.tar.gz"
      sha256 "54b7d19cf216bc260b3e522e0b64ea168129609a66a5dcc31a6e7fe5cd2ed110"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
