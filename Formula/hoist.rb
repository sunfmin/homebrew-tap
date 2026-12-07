class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.40"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.40/hoist-0.1.40-macos-universal.tar.gz"
    sha256 "1b9d049e7705115ff250ca0c7a4e224dd0569469c5ab8692cc9f24878ce00365"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.40/hoist-0.1.40-linux-arm64.tar.gz"
      sha256 "f7a5a71e7c4387d074579e7b5476fc901d28699ca206fe48d931c07ffe0431d6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.40/hoist-0.1.40-linux-x86_64.tar.gz"
      sha256 "b2da4e685ab60933df1e3bc2a368e2d50df574182e30287b9237cab4d0eea893"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
