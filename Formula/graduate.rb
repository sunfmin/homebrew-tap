class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.40"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.40/graduate-0.1.40-macos-universal.tar.gz"
    sha256 "0fb3962f2f92e9d98042c9c242f6ed959c8711da206de67f0f119003fac4ab13"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.40/graduate-0.1.40-linux-arm64.tar.gz"
      sha256 "f8dad117b762d4009e0567de81f9df1c49be553fb6f81eebb8900232c55437e7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.40/graduate-0.1.40-linux-x86_64.tar.gz"
      sha256 "6171121162f7bb439eb7b676e1698774f60f69c7228bbb113c641c35ae0e7d1d"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
