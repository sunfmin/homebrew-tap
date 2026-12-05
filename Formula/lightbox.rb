class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.6"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.6/lightbox-0.1.6-macos-universal.tar.gz"
    sha256 "2bb4d92eb1f5897c24a0e68154f31d526969d269274af9828db13fb2844235db"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.6/lightbox-0.1.6-linux-arm64.tar.gz"
      sha256 "9b7fd2e6782cc6f4572ff9d685f9703bdc1cb9907c3024a9bee075575bc00e33"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.6/lightbox-0.1.6-linux-x86_64.tar.gz"
      sha256 "04c04fa96f0353536f1dd17ca0b7a6aa63a2bed381d9b73a8118a6e379484c72"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
