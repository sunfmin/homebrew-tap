class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.41"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.41/hoist-0.1.41-macos-universal.tar.gz"
    sha256 "e3d3edf4fd61b51ff13068bbbc6845c0f49eff331c1dc413f4de33c716c5e259"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.41/hoist-0.1.41-linux-arm64.tar.gz"
      sha256 "a1d574a8fa4214e149d65923075bea7027778502e4f93608b5be5e4261f2030d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.41/hoist-0.1.41-linux-x86_64.tar.gz"
      sha256 "51f90eda8fbddd9151bc01d47930c1c6b3f2bce2abdf3746b9fbd493cf02df00"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
