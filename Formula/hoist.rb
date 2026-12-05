class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.6"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.6/hoist-0.1.6-macos-universal.tar.gz"
    sha256 "64ccecaeabc0579b4df1a062aa9935b88b1d5a9c80664a371c0d4a5d1aa425fd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.6/hoist-0.1.6-linux-arm64.tar.gz"
      sha256 "72262a8e72cda4531ddff8508e662639cb9bbb0b8bb40fe0d09d4767efdd2085"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.6/hoist-0.1.6-linux-x86_64.tar.gz"
      sha256 "a156f19091a24cb113401e43dd6387df055b57fa12c30f007902e19682299cf4"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
