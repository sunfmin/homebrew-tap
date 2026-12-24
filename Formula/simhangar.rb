class Simhangar < Formula
  # audience: agent
  # agent-when: Use when a task runs an app, its tests or its screenshots in an iOS or iPadOS simulator on a Mac where simhangar is installed, or needs a simulator with push, photos or another system feature on, instead of creating, booting or erasing one with `xcrun simctl`; or asks why a simulator lease waits, or how many simulators run at once.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.11"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.11/simhangar-0.1.11-macos-arm64.tar.gz"
    sha256 "b57c6708d1ea2dc5f12a80d9e78265ccd2447f5bdac6dece430b0cb91d3d2991"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.11/simhangar-0.1.11-linux-arm64.tar.gz"
      sha256 "2277006f342c65b9d8691fe8ac2a31a579dcd4ac3498b11e87446117298263a9"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.11/simhangar-0.1.11-linux-x86_64.tar.gz"
      sha256 "e2d5ae16a79c8fd0887805f09f8b50a01a62f65d8c177b22faa36e87a9e3736d"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
