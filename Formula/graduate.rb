class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.73"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.73/graduate-0.1.73-macos-universal.tar.gz"
    sha256 "bde6717dd57b128456508263b088c13bd62242bbc65f5cc6f33decb86446c6e8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.73/graduate-0.1.73-linux-arm64.tar.gz"
      sha256 "914e882dbab4cc506a7bf3ff81dd08920d7a8a43410913b76cc6d1e111f7274d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.73/graduate-0.1.73-linux-x86_64.tar.gz"
      sha256 "df03a0df6064751c395ff85f6744f63d66588bbb7b05450fca17d2a29e0691ff"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
