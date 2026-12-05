class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.7"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.7/lightbox-0.1.7-macos-universal.tar.gz"
    sha256 "3d6c615cbe07fb69468c6d61084f16164116b1fe51b64cc080e2c307001fbf08"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.7/lightbox-0.1.7-linux-arm64.tar.gz"
      sha256 "e6e94083555ce3f61ea2da322692eb00bd021c9a9fb9796f489269523b5ac066"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.7/lightbox-0.1.7-linux-x86_64.tar.gz"
      sha256 "d62f969bbed83f389c49747fd836aabb60149e2cd5d316d18fc55cedd9722ffb"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
