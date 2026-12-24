class Simhangar < Formula
  # audience: agent
  # agent-when: Use when a task runs an app, its tests or its screenshots in an iOS or iPadOS simulator on a Mac where simhangar is installed, or needs a simulator with push, photos or another system feature on, instead of creating, booting or erasing one with `xcrun simctl`; or asks why a simulator lease waits, or how many simulators run at once.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.9"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.9/simhangar-0.1.9-macos-arm64.tar.gz"
    sha256 "3205d74c0f098f82cae21491f42abb1e61023faeee10befc31f0360fa6bcd819"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.9/simhangar-0.1.9-linux-arm64.tar.gz"
      sha256 "efe1a144a917483c72e5533676f02d40bbd5e909f20ae55878a4f36bd8093007"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.9/simhangar-0.1.9-linux-x86_64.tar.gz"
      sha256 "d24177f2c94b93d3468a8bc2ec1e210e43b5d9d192265b6f7ad2b68c373e10a2"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
