class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.78"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.78/lightbox-0.1.78-macos-universal.tar.gz"
    sha256 "03bb9763684f77552b23fb651cfe4ed1c1d07ffead4bc3bb7c9c9cb68f54069e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.78/lightbox-0.1.78-linux-arm64.tar.gz"
      sha256 "da86845445f52400653378718b2dd832f67f53aff60fbcfa2a1856b9ae49632a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.78/lightbox-0.1.78-linux-x86_64.tar.gz"
      sha256 "f569fdcf07d76cebaa1865338bfc746ffcee7174e8c19f7827aeab268c81f0cd"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
