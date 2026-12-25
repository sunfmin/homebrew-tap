class Simhangar < Formula
  # audience: agent
  # agent-when: Use when a task runs an app, its tests or its screenshots in an iOS or iPadOS simulator on a Mac where simhangar is installed, or needs a simulator with push, photos or another system feature on, instead of creating, booting or erasing one with `xcrun simctl`; or asks why a simulator lease waits, or how many simulators run at once.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.16"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.16/simhangar-0.1.16-macos-arm64.tar.gz"
    sha256 "ce55227712a4449d3608d739ef31e49dcbb3768e8a2fae4b30735dedd86f17bf"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.16/simhangar-0.1.16-linux-arm64.tar.gz"
      sha256 "4447ed607e326656b8decfa9a2038427394f960f1c6923cce84cc6d4c6fdd07f"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.16/simhangar-0.1.16-linux-x86_64.tar.gz"
      sha256 "773c09fa31beeafa1290367d4185b4db2a0e630b81bc9bbbfce94e983f818cf5"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
