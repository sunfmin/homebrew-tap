class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.113"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.113/lightbox-0.1.113-macos-universal.tar.gz"
    sha256 "09880856464587a6b43101d076c1f643f22f98a7f9c831b6c0700924294d90cb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.113/lightbox-0.1.113-linux-arm64.tar.gz"
      sha256 "aed2e96f3e429cbe5bb18e905695588be00eebcc575678d8133f3d1bc3645d54"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.113/lightbox-0.1.113-linux-x86_64.tar.gz"
      sha256 "c3caf5c0f5cbc4e49518398e0688a34d4564521de99733203de0de76e7230e6d"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
