class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.64"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.64/graduate-0.1.64-macos-universal.tar.gz"
    sha256 "f2b156038e5078fcac47ecc486c9ad575c52176ddcc5f4b1ae7503b3db61af19"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.64/graduate-0.1.64-linux-arm64.tar.gz"
      sha256 "876f0edde4949a2fdf2fa15ab7cf120f0e3dd34382f1b86b473fd3e857723677"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.64/graduate-0.1.64-linux-x86_64.tar.gz"
      sha256 "27bd1ef1d313644028a4494bc4354275d2701dd5fa115d1cc45b0e4b44df9e59"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
