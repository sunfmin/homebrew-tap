class Simhangar < Formula
  # audience: agent
  # agent-when: Use when a task runs an app, its tests or its screenshots in an iOS or iPadOS simulator on a Mac where simhangar is installed, or needs a simulator with push, photos or another system feature on, instead of creating, booting or erasing one with `xcrun simctl`; or asks why a simulator lease waits, or how many simulators run at once.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.17"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.17/simhangar-0.1.17-macos-arm64.tar.gz"
    sha256 "cc23ebe8df0d20f48c440b9f27e1a4ae8df11f7e1c6bc48523f85b3d258fb421"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.17/simhangar-0.1.17-linux-arm64.tar.gz"
      sha256 "a49b075d5ab3dd1a3fcfff21e82cb72bf062f176f48f2238f63e11c82cd5282f"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.17/simhangar-0.1.17-linux-x86_64.tar.gz"
      sha256 "4b1f2bae85437dbf416f2b3485056332865a2f47bfb5eee907b7c889b53559bf"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
