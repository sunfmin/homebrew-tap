class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.0"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.0/graduate-0.1.0-macos-universal.tar.gz"
    sha256 "d088788081adacf80d3ecda1488df4a28f1d38fa7e8bb8cf73bcf1cca88be43a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.0/graduate-0.1.0-linux-arm64.tar.gz"
      sha256 "c8eebb5ce72ff8cb3f03153dce6756ccb04432f10b5bb7e012352bc826739dfc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.0/graduate-0.1.0-linux-x86_64.tar.gz"
      sha256 "dcce30dd99e94a6c4f48afd426f027000581b58996ef935028f25f5fb88940b6"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
