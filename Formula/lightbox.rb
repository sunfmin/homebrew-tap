class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.72"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.72/lightbox-0.1.72-macos-universal.tar.gz"
    sha256 "a19b6750dcf9446146218b74c205aa492747aae3734929977bddc8b337e54588"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.72/lightbox-0.1.72-linux-arm64.tar.gz"
      sha256 "0f6d5306fdb965dd7cc2cf4ee439e987e9c0f37ee8e2e78e2c61b3f5aebc70d8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.72/lightbox-0.1.72-linux-x86_64.tar.gz"
      sha256 "99cfef235e16598842203a5c88964c69dc74bdcc880d979aeb4bd22c81cccfa2"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
