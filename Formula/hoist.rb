class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.52"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.52/hoist-0.1.52-macos-universal.tar.gz"
    sha256 "47a1617cf901606523cdffd98a975e3e75a8aa99af982b4bb5b409665dc35764"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.52/hoist-0.1.52-linux-arm64.tar.gz"
      sha256 "97fd5080ea8e0cf6c3f34b8a84700bb268253c822723fad6a798dc24eab88639"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.52/hoist-0.1.52-linux-x86_64.tar.gz"
      sha256 "86646923e1854791c8a3e82b39a876c1046d1428b1a402d553fd6e4e73efb1a4"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
