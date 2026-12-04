class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.1"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.1/graduate-0.1.1-macos-universal.tar.gz"
    sha256 "24685f8cf1f5202337bb2e3de39a15cfbfb6249f6c3ec5cf4406e539dcdb115e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.1/graduate-0.1.1-linux-arm64.tar.gz"
      sha256 "d533bd8387802df037c733f07a97d5a438c0921642d141a92d0ce7e43ae20ded"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.1/graduate-0.1.1-linux-x86_64.tar.gz"
      sha256 "c1452c283beaaf2050a81867e0ebea0ee643e9552034c655216c38acf39c064b"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
