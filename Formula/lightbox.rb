class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.89"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.89/lightbox-0.1.89-macos-universal.tar.gz"
    sha256 "542a7499b447e5b544622626ae86e46ffee252184efacdb104f6c6ac4e6594a3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.89/lightbox-0.1.89-linux-arm64.tar.gz"
      sha256 "d2232ad6ad5344248f4372771cc363e80ddcbb9947e5158d4cdd90434a8cba83"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.89/lightbox-0.1.89-linux-x86_64.tar.gz"
      sha256 "ea6b082b1fd070e22e6a5c37723b75d6d82cecbda66568556c7ff9b2f0111ffa"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
