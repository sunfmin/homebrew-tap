class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.61"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.61/graduate-0.1.61-macos-universal.tar.gz"
    sha256 "2118d3ad91cf98ecead4bb82cf8b7779743b693b89fe65cf5a2376a51a6d5fa4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.61/graduate-0.1.61-linux-arm64.tar.gz"
      sha256 "01a6b9d8d99eede8cf316643897f0506f78d8fda4e1992f22717b94d5943de2f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.61/graduate-0.1.61-linux-x86_64.tar.gz"
      sha256 "68d1003239fa5bad46acfffe58c35722ec28f5a29cec8d962c3d333da4fa53c2"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
