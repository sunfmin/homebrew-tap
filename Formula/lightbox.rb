class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.61"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.61/lightbox-0.1.61-macos-universal.tar.gz"
    sha256 "5b6415508b66f6f39000fa0efafc2f1b9f28ecd0a7dbec2b0a936da916cb73ac"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.61/lightbox-0.1.61-linux-arm64.tar.gz"
      sha256 "d7f6231e6d7fcfb7db194bb26cef1c7c47820a2e4790904ebe5f2d26ee25cd86"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.61/lightbox-0.1.61-linux-x86_64.tar.gz"
      sha256 "556d3889a2f9178008651ad1651c6c6c01898c26942f6188f7377644d489bcab"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
