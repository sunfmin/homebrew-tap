class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.74"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.74/graduate-0.1.74-macos-universal.tar.gz"
    sha256 "87c59d7336ea9cd4197dabc8983bcaa6e6c36acee0e411e73727e8eafa34c5c2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.74/graduate-0.1.74-linux-arm64.tar.gz"
      sha256 "f22390c6dda6d349c8b96b9994b67aaf7d55f2838f0540eb4b4082c96be2d2fe"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.74/graduate-0.1.74-linux-x86_64.tar.gz"
      sha256 "a47d3b68aa98255760a0ecfb89ca90ceedee057a7233a91bb86b8ae88f31f9c7"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
