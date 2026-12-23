class Simhangar < Formula
  # audience: agent
  # agent-when: Use when a task runs an app, its tests or its screenshots in an iOS or iPadOS simulator on a Mac where simhangar is installed, or needs a simulator with push, photos or another system feature on, instead of creating, booting or erasing one with `xcrun simctl`; or asks why a simulator lease waits, or how many simulators run at once.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.8"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.8/simhangar-0.1.8-macos-arm64.tar.gz"
    sha256 "3d2ec640167061bb877f505dfcaed16bee293e41b8194f11e40519e88b27b401"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.8/simhangar-0.1.8-linux-arm64.tar.gz"
      sha256 "c176099241a33c1438dd2ca85f4a4f141dc45dfb7ac2e99b8a0cb9163a644f8c"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.8/simhangar-0.1.8-linux-x86_64.tar.gz"
      sha256 "93841c0fa83ec837231ef0f1183f5f80dd36d0130888bb5f55bdc267e6aa121b"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
