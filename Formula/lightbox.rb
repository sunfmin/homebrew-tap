class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.74"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.74/lightbox-0.1.74-macos-universal.tar.gz"
    sha256 "1b663c78453f8de75ff838dd7a3bbf141f31dd1a854dd694a1ed78325dceb942"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.74/lightbox-0.1.74-linux-arm64.tar.gz"
      sha256 "6e47f9bd5732a257270ef684d4974811c770442856e0c6131015064d988865c6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.74/lightbox-0.1.74-linux-x86_64.tar.gz"
      sha256 "39d2ffb13f2561bfa5911c31e92dad84f91e99c139b3b6168703edca751f5b26"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
