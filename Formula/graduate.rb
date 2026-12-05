class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.16"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.16/graduate-0.1.16-macos-universal.tar.gz"
    sha256 "e2fa92e327f44533dfc058699cb78d7792a2feed1828e8cbd342c0f4920caaa1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.16/graduate-0.1.16-linux-arm64.tar.gz"
      sha256 "732d1059a813544974ed5f7d86b8b5b799fadc951b80347eaa1157d9508d6024"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.16/graduate-0.1.16-linux-x86_64.tar.gz"
      sha256 "3b09306efc3a13e6811b2e02d3318240afff2d0bd67f0018afd61d69b9b9b9e8"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
