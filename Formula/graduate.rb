class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.88"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.88/graduate-0.1.88-macos-universal.tar.gz"
    sha256 "c63ba662a017f33ba1eae26fa6e73119e10a824545389c49af2811c8b039356a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.88/graduate-0.1.88-linux-arm64.tar.gz"
      sha256 "f61e556ab36bfd5965c20846f21128ddd9049968cd8a68c2be25d625327dbcde"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.88/graduate-0.1.88-linux-x86_64.tar.gz"
      sha256 "01fc037a49e4d39f2ccf0810f5dd46e5e8ad65e6eb9da3dfea4ae7ddc0bef875"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
