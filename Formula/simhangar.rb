class Simhangar < Formula
  # audience: agent
  # agent-when: Use when a task runs an app, its tests or its screenshots in an iOS or iPadOS simulator on a Mac where simhangar is installed, or needs a simulator with push, photos or another system feature on, instead of creating, booting or erasing one with `xcrun simctl`; or asks why a simulator lease waits, or how many simulators run at once.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.6"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.6/simhangar-0.1.6-macos-arm64.tar.gz"
    sha256 "5c86334f338a2f3ac082ee87a782e1596536b3549b7ae17d688a469004332c72"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.6/simhangar-0.1.6-linux-arm64.tar.gz"
      sha256 "bd5a7beed6cb01d2943415437d52faff31ac36c22e568c240eec761eb5e7f694"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.6/simhangar-0.1.6-linux-x86_64.tar.gz"
      sha256 "10ca0e03b3e1ef4441db13055ca0902c4236b75631a5a4a9607e07f9e4f06a78"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
