class Simhangar < Formula
  # audience: agent
  # agent-when: Use when a task runs an app, its tests or its screenshots in an iOS or iPadOS simulator on a Mac where simhangar is installed, or needs a simulator with push, photos or another system feature on, instead of creating, booting or erasing one with `xcrun simctl`; or asks why a simulator lease waits, or how many simulators run at once.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.7"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.7/simhangar-0.1.7-macos-arm64.tar.gz"
    sha256 "b3286d6031abbc2bdb48f856a226c1abb016f3f91814d7f9ecb7311bfbd9bce5"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.7/simhangar-0.1.7-linux-arm64.tar.gz"
      sha256 "ba175e36a4764c7be430471ed97e634d189b35c13aa225ceedc3045325112af6"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.7/simhangar-0.1.7-linux-x86_64.tar.gz"
      sha256 "4290a155601d350f45c1ba40d2e990814f383ebb204c076e532fb7d119eb6c53"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
