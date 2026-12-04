class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.8"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.8/graduate-0.1.8-macos-universal.tar.gz"
    sha256 "cf64c4e30d23119247301949cc060d014c80aa1d39f855bc2fccda43c6f76fa9"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.8/graduate-0.1.8-linux-arm64.tar.gz"
      sha256 "8578842cb98f4a03434f02413969f8cc29b600e9769e68f316b2214478c74429"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.8/graduate-0.1.8-linux-x86_64.tar.gz"
      sha256 "182602713f695a0766e02b5fd78c9f988d1bebb86290b0cd66865714c156885c"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
