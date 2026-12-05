class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.3"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.3/lightbox-0.1.3-macos-universal.tar.gz"
    sha256 "42f941b48c9d55f952d2b91da42e7863917e1acf58a34a440c592963e8b9862a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.3/lightbox-0.1.3-linux-arm64.tar.gz"
      sha256 "3488b74123d0f6a85027019e1e05118fa7c72afc54eec75d051164e6442d47fc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.3/lightbox-0.1.3-linux-x86_64.tar.gz"
      sha256 "d0803d8b093a4167458a5755e2b74b3b20ba4c00c9378993e90e640ad4107203"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
