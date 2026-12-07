class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.54"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.54/graduate-0.1.54-macos-universal.tar.gz"
    sha256 "b2405a6f8b4e7bd023dc7aac933edc6571d4065d316de2784b8a07cdf98521bf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.54/graduate-0.1.54-linux-arm64.tar.gz"
      sha256 "c31276cb0df10e915c90b9718d1be7aa72f7a6929934648d7d8e0c6d99bc66b7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.54/graduate-0.1.54-linux-x86_64.tar.gz"
      sha256 "3bb10808abcf446f289150aeec7a33726e69419194e9797205974bc6bbb6d19c"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
