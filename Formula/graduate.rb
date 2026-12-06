class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.34"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.34/graduate-0.1.34-macos-universal.tar.gz"
    sha256 "64fe5bc5493f342d9bc8dba887ee95fe66340e22fc465f7eb358842be2a12255"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.34/graduate-0.1.34-linux-arm64.tar.gz"
      sha256 "e6ee74563a1484afbe8f22992b84a6a24ba7e479e7c20526a29f647210e50268"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.34/graduate-0.1.34-linux-x86_64.tar.gz"
      sha256 "aadc70017c676a1afaa2fd2e3bd3ff667a99bfc7ff77b3f59454048f42f5a5af"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
