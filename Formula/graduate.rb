class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.76"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.76/graduate-0.1.76-macos-universal.tar.gz"
    sha256 "1cb4a32df40f7e359df2af60d48ec7019eea16cff5d32c265908eb5604436307"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.76/graduate-0.1.76-linux-arm64.tar.gz"
      sha256 "c4ebbc865b6d13cbfae63cce1683436b76e17ed940abf1c29ec6759930c5fca2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.76/graduate-0.1.76-linux-x86_64.tar.gz"
      sha256 "7e5fbfa022cd5f80af06fe9d433c6a958e3e4d9e3d29daba51c3de6a36cf7d6e"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
