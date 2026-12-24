class Simhangar < Formula
  # audience: agent
  # agent-when: Use when a task runs an app, its tests or its screenshots in an iOS or iPadOS simulator on a Mac where simhangar is installed, or needs a simulator with push, photos or another system feature on, instead of creating, booting or erasing one with `xcrun simctl`; or asks why a simulator lease waits, or how many simulators run at once.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.14"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.14/simhangar-0.1.14-macos-arm64.tar.gz"
    sha256 "f98c617bbe4cbe6b16327fe89eaaff71d8ec6772c1f166800a31994da1c1e682"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.14/simhangar-0.1.14-linux-arm64.tar.gz"
      sha256 "44d3d957e656dc5939bc032683491c9f1ca5fa8620ce28c8f1469e97c1379fe7"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.14/simhangar-0.1.14-linux-x86_64.tar.gz"
      sha256 "c0e38f7ead545442d4e85dedcaafd3489b937333539709833bb9a6cc4d747286"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
