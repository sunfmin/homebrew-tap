class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.62"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.62/graduate-0.1.62-macos-universal.tar.gz"
    sha256 "f0b5263aa73e5775f1d6c431e89bafcdf77f5aa5c4c21b6a570f6e321cac40c7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.62/graduate-0.1.62-linux-arm64.tar.gz"
      sha256 "e21d9b195611f6b2e02f90cbeef598f5925ddefd75125f503ddb41eecffb1b4f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.62/graduate-0.1.62-linux-x86_64.tar.gz"
      sha256 "d829a5579817ce04558c3033c8547b6e47b712c1840e477bbc330f1b350619ea"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
