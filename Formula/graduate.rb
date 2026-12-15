class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.101"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.101/graduate-0.1.101-macos-universal.tar.gz"
    sha256 "a9e8e0daa4a1f1f27072c5d76d2c416a0c658765f06164d0d3745bd6cc8a3672"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.101/graduate-0.1.101-linux-arm64.tar.gz"
      sha256 "d183789d6c47fed6fd131ad6420b94b729837fe32290059fd606493b6db0f08f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.101/graduate-0.1.101-linux-x86_64.tar.gz"
      sha256 "00340e3f80cb2b43e9688f0ffe802429a78fd2bdd90b580f3c9b6fca8e03b5a0"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
