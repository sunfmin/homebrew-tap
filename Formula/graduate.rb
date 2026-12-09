class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.70"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.70/graduate-0.1.70-macos-universal.tar.gz"
    sha256 "dc9dc983a55268fbea8ccb47dfccb2da43af65859a4860ff47e4f9a0ad766ee7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.70/graduate-0.1.70-linux-arm64.tar.gz"
      sha256 "a241def24d4e27cc885ab6b1e0a7a75bb903b3c14dca98771471934fef2d1862"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.70/graduate-0.1.70-linux-x86_64.tar.gz"
      sha256 "13a853d02ef5c887ea417a3668cbb639ae06346921803aea4ceb736157113ec4"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
