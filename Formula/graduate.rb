class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.20"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.20/graduate-0.1.20-macos-universal.tar.gz"
    sha256 "b4d230c6550855bea7037f48648a5490070b071e85f860150e02a005296d28a2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.20/graduate-0.1.20-linux-arm64.tar.gz"
      sha256 "3524e7cfff702fbccf434f0812465014603c7b9bf74739e1aaed5f30c8991144"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.20/graduate-0.1.20-linux-x86_64.tar.gz"
      sha256 "3e4bf8a04c87fd18cf0d53927302b4095302b467fcac30eea4401d185dd83a6e"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
