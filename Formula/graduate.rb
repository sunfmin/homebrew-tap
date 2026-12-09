class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.72"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.72/graduate-0.1.72-macos-universal.tar.gz"
    sha256 "796f7430c526f2b10c1fc5572cf1581d3aa10e773def3f2fa25467b2c4bb7582"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.72/graduate-0.1.72-linux-arm64.tar.gz"
      sha256 "a8ca11d88f9d8953886a27e3ff1cacc2a150d3c49953edd24cda046ec243547f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.72/graduate-0.1.72-linux-x86_64.tar.gz"
      sha256 "001b044b6994ac47f38e15a8a7a7a4029cf94af8a3c0ffc699cad79973474fea"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
