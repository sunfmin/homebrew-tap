class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.53"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.53/graduate-0.1.53-macos-universal.tar.gz"
    sha256 "4153e7214401b29cbe869d21c91630c1dc45059de31d604dfa4a0844134dbdc4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.53/graduate-0.1.53-linux-arm64.tar.gz"
      sha256 "98f4539d77dd187f85ccbe08244c6a67f21c2b215b0065fea6112e203f05ada4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.53/graduate-0.1.53-linux-x86_64.tar.gz"
      sha256 "0b7309c6dff8b0ce437e25177a3106257a18c0d7763e61e4af57024c6712a23f"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
