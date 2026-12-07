class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.39"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.39/hoist-0.1.39-macos-universal.tar.gz"
    sha256 "dff029022f239c497b33e52eeb76a6f235fd28dac203e02e397bf0fb95117dbe"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.39/hoist-0.1.39-linux-arm64.tar.gz"
      sha256 "dc3db42b5a63f8db840aa3e95257acc41d822354945251317b8e66cb4bbf011e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.39/hoist-0.1.39-linux-x86_64.tar.gz"
      sha256 "daaaf37ac3f991fb58f56425b71303e89222d8796393d9ddd97ce86a27f5907d"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
