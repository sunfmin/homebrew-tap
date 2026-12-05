class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.21"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.21/graduate-0.1.21-macos-universal.tar.gz"
    sha256 "2499f431f989a69f2d40ec8df3c4824385e1d97747b72646e96442965e1ad672"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.21/graduate-0.1.21-linux-arm64.tar.gz"
      sha256 "055a0e030780ae280b63cc9f857567a09e6e5ac7c14ba73a2c940d7c7800123b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.21/graduate-0.1.21-linux-x86_64.tar.gz"
      sha256 "ee69543a3746705d306726e712c12d0d9b0d6d8c9f96b0e96819a25e46c87f98"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
