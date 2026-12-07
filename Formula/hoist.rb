class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.42"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.42/hoist-0.1.42-macos-universal.tar.gz"
    sha256 "5c23e37ad7a9506a3842f15d00d3383bbf77221128d11e3eca7bfb258f1c2900"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.42/hoist-0.1.42-linux-arm64.tar.gz"
      sha256 "9d004f3fecfff1cb56a33c5d2d0c4b3c03ab47477d3127164435b27936d50450"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.42/hoist-0.1.42-linux-x86_64.tar.gz"
      sha256 "58acf015581d7349ae2a08e76115f98c799c5e78eac43527bf4219a2594fe61b"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
