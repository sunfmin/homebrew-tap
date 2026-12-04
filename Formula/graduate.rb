class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.3"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.3/graduate-0.1.3-macos-universal.tar.gz"
    sha256 "2dc038a6f0d036b84883d5a158e3cf7f5660ec5c4000ea0dd420bc50ca90fb4c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.3/graduate-0.1.3-linux-arm64.tar.gz"
      sha256 "774db23a8736ecab743a8a3753eec465aed646cb60e94ea621dc2aa929589a02"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.3/graduate-0.1.3-linux-x86_64.tar.gz"
      sha256 "6a9dd8f56bbb74f3e8e3f30ab2b3cd2c64b7c09de07d073122eb44b36b910349"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
