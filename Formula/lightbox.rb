class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.38"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.38/lightbox-0.1.38-macos-universal.tar.gz"
    sha256 "bec7d56f5320412e6144a17666b04e2f0811701285d4b5d98e7a376822979298"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.38/lightbox-0.1.38-linux-arm64.tar.gz"
      sha256 "44c370a76ad68aca0f3b98edcb3123c077c499b492eb061d6a629b958dd8ab2c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.38/lightbox-0.1.38-linux-x86_64.tar.gz"
      sha256 "0258ffdd5086bfbf10478abc84e90c1b1c372fdb5bc2e29b388793af8c242781"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
