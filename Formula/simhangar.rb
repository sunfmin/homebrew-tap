class Simhangar < Formula
  # audience: agent
  # agent-when: Use when a task runs an app, its tests or its screenshots in an iOS or iPadOS simulator on a Mac where simhangar is installed, or needs a simulator with push, photos or another system feature on, instead of creating, booting or erasing one with `xcrun simctl`; or asks why a simulator lease waits, or how many simulators run at once.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.1/simhangar-0.1.1-macos-arm64.tar.gz"
  sha256 "11dbf1305632001cd906a6f8129acf4373af2463344e7fcbaab211136f574bab"
  version "0.1.1"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
