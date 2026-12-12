class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.85"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.85/graduate-0.1.85-macos-universal.tar.gz"
    sha256 "71f15c5aaa3bfca0b4e7df019c86f368b2e62343304db34104506395109a13cc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.85/graduate-0.1.85-linux-arm64.tar.gz"
      sha256 "af8bf8eb0eddde6bea2fc46124087be14b1bc8a6936c36c9c10ced4500fc342f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.85/graduate-0.1.85-linux-x86_64.tar.gz"
      sha256 "8b747c94aa5325eeb9b0eaf86e4826dff751c42d11eed41f2e53519b2dddc5af"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
