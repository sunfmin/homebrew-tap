class Simhangar < Formula
  # audience: agent
  # agent-when: Use when running an app, its tests or screenshots in an iOS simulator, instead of `xcrun simctl`, or when a simulator lease waits.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.18"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.18/simhangar-0.1.18-macos-arm64.tar.gz"
    sha256 "fb4e335ef697324f50fa93d38b833512d693a2b015d64bb6c38b3744b5dde0dc"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.18/simhangar-0.1.18-linux-arm64.tar.gz"
      sha256 "6d81eefd81963edbfdf6b66d2e9a7d080f7da3d7f7d6928e678be774fa7ffed7"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.18/simhangar-0.1.18-linux-x86_64.tar.gz"
      sha256 "9d362d8209fa5c5956d5faee8892c333a9f896de62afaf19c46463d8a897f9a2"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
