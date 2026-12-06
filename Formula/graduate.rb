class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.32"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.32/graduate-0.1.32-macos-universal.tar.gz"
    sha256 "1a0ba05e3e4314fdd868ac68b8410ee65a64713a9f427abf29388980f1fb46fc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.32/graduate-0.1.32-linux-arm64.tar.gz"
      sha256 "e6d4b36ef3b3a5203255029b4486d83b683a218a6b7fb921ed88cf845c2b4325"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.32/graduate-0.1.32-linux-x86_64.tar.gz"
      sha256 "47faa8217b036a073a2a4ba4c8d0020b572e91455d393ee80a482e273823c9ed"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
