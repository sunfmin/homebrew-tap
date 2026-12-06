class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.29"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.29/graduate-0.1.29-macos-universal.tar.gz"
    sha256 "638ecd5eda94feee1540ce5f3d0a146251929101fe81ca66f2977743994da144"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.29/graduate-0.1.29-linux-arm64.tar.gz"
      sha256 "fe96daac7d22cfa34fd7cf25498ea39595d999dc64f00ac62cedf188318a91ef"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.29/graduate-0.1.29-linux-x86_64.tar.gz"
      sha256 "0d1d468625f60c386707272be2a8b83d591433634145967f22c33ce83bff4fce"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
