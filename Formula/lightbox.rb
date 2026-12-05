class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.8"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.8/lightbox-0.1.8-macos-universal.tar.gz"
    sha256 "a53c2e7d3bb06f187e48bf99404c89811fe06c86b6170b607d85f47d371b13b6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.8/lightbox-0.1.8-linux-arm64.tar.gz"
      sha256 "29469a205a16c73bb46668b3cc5db9e5834b768a99471bbb2746f769d436bb06"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.8/lightbox-0.1.8-linux-x86_64.tar.gz"
      sha256 "f1b7ac1adb974f8dc922a349ea430c340df8f499e9f0318e7c175979ade11ce6"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
