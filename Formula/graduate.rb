class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.14"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.14/graduate-0.1.14-macos-universal.tar.gz"
    sha256 "5cc57a3e0a7eff9f0fc91dd46123a9a1059b03b3f1ee7218857131d29b1c1331"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.14/graduate-0.1.14-linux-arm64.tar.gz"
      sha256 "63e9fb59017ac06253114c8eec54686a7d201df19e9ba91255716d284a344ca1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.14/graduate-0.1.14-linux-x86_64.tar.gz"
      sha256 "c861c5df554192f3e7a9c356f0a4216f01a4adfcbd051a1469961e8721eabef5"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
