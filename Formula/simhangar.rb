class Simhangar < Formula
  # audience: agent
  # agent-when: Use when a task runs an app, its tests or its screenshots in an iOS or iPadOS simulator on a Mac where simhangar is installed, or needs a simulator with push, photos or another system feature on, instead of creating, booting or erasing one with `xcrun simctl`; or asks why a simulator lease waits, or how many simulators run at once.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.13"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.13/simhangar-0.1.13-macos-arm64.tar.gz"
    sha256 "0c96e32fae309b5088161d72fe98dc01d474835e34207fd79a5e72822e2f3bf4"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.13/simhangar-0.1.13-linux-arm64.tar.gz"
      sha256 "3069f551ed50af70819274953bdb327ae13a8bc0dfa93704d5c5a50b6cf70b1b"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.13/simhangar-0.1.13-linux-x86_64.tar.gz"
      sha256 "c3d3ddb8f91b070af1e7a44c3199bae3e524b42a36abcbe13b7ac68c1621ac35"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
