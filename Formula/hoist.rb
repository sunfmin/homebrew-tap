class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.88"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.88/hoist-0.1.88-macos-universal.tar.gz"
    sha256 "bc9627b2dd2df172bb2d008a8daee0a466121ddd38e3d2659f2eb98f71a1d411"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.88/hoist-0.1.88-linux-arm64.tar.gz"
      sha256 "5bcb600eac444e899c79281454b84124fcda66446cb185d7e1c07a48ff22c55e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.88/hoist-0.1.88-linux-x86_64.tar.gz"
      sha256 "3d3754583e56f01b1d79d09a79dac0d4cbd330b1b164c2601fba216aa3788fee"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
