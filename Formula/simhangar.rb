class Simhangar < Formula
  # audience: agent
  # agent-when: Use when a task runs an app, its tests or its screenshots in an iOS or iPadOS simulator on a Mac where simhangar is installed, or needs a simulator with push, photos or another system feature on, instead of creating, booting or erasing one with `xcrun simctl`; or asks why a simulator lease waits, or how many simulators run at once.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.10"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.10/simhangar-0.1.10-macos-arm64.tar.gz"
    sha256 "67d6128f1f313d4634a84117095545f8e61d5741fa68a67cd7f8daf371c7fda2"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.10/simhangar-0.1.10-linux-arm64.tar.gz"
      sha256 "631554d35246970308752f482f1b9a4c69aa7ef3aa2f54ef05786825093f6e4a"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.10/simhangar-0.1.10-linux-x86_64.tar.gz"
      sha256 "0aa41f490e61fe3a37536f09b2274ba0ab6de101e04334d33d35ce70e003bf7b"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
