class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.34"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.34/lightbox-0.1.34-macos-universal.tar.gz"
    sha256 "0cf2f6e75b0bd132f077a0314ba84ac49789990a8c9ed1320dfe2d379fc25705"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.34/lightbox-0.1.34-linux-arm64.tar.gz"
      sha256 "c6bd345c744c782469175a1e1c4634728ebe3380d856c8f6c0e33f8b10cb9505"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.34/lightbox-0.1.34-linux-x86_64.tar.gz"
      sha256 "67dccfea335c221996c4b12b91f40d4b2e68535bffb1389997c4a502f5aa1f9d"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
