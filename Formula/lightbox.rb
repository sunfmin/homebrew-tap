class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.42"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.42/lightbox-0.1.42-macos-universal.tar.gz"
    sha256 "f55a47da7bdd051cc200874a338638c3571f745462b765f1e7d3c81d79454509"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.42/lightbox-0.1.42-linux-arm64.tar.gz"
      sha256 "969eaeb3af2938383755e4527ef413fcde8e584f924172eeb764d4ea1adf4f5f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.42/lightbox-0.1.42-linux-x86_64.tar.gz"
      sha256 "4795326c8727f8fbc143cbca5962c9b5c6ecc38ebdf190409217b30c41346b82"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
