class Simhangar < Formula
  # audience: agent
  # agent-when: Use when running an app, its tests or screenshots in an iOS simulator, instead of `xcrun simctl`, or when a simulator lease waits.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.19"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.19/simhangar-0.1.19-macos-arm64.tar.gz"
    sha256 "6b782a29fcd7400b03ec8d94f934651fb9e0826187ee48a2272bd7dc72306973"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.19/simhangar-0.1.19-linux-arm64.tar.gz"
      sha256 "64456ddb203e5100f939b3d01639cc6642863856402868f9d41628175e733b47"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.19/simhangar-0.1.19-linux-x86_64.tar.gz"
      sha256 "af58c261f96cf7a63e53848cb0084a818d74584bbfe4967cfbc46a37bc8037ff"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
