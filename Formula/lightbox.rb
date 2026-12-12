class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.110"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.110/lightbox-0.1.110-macos-universal.tar.gz"
    sha256 "315364a89a1030c6566d21b2fee102a2bec674ecffcf55c818c190856d6ee1ff"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.110/lightbox-0.1.110-linux-arm64.tar.gz"
      sha256 "ce386a00daae0aca0a218257fed7c4e399ecfc697c1d40cf15f427732a4bf849"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.110/lightbox-0.1.110-linux-x86_64.tar.gz"
      sha256 "7dc50f87851084a3ec0c3064c620728aa0895c6bdf4f21b72ce7a6f9b8335ee3"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
