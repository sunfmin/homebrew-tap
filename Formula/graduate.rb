class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.31"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.31/graduate-0.1.31-macos-universal.tar.gz"
    sha256 "c3e5c6aba3b7b76a7420dbf68475f7243461e43af2e117d00caf60cb1e4e26e1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.31/graduate-0.1.31-linux-arm64.tar.gz"
      sha256 "c5ddefccd4835c6256ace2a99f6c69dbd3581f9ce83840e8d4aa7e2913a0cd61"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.31/graduate-0.1.31-linux-x86_64.tar.gz"
      sha256 "f0f9eb7c0f22cc1bf4814b7a07297ccb038f3fcac803d148ca6de17603ba1906"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
