class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.103"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.103/graduate-0.1.103-macos-universal.tar.gz"
    sha256 "f161e9631ca2bc02be9ac9917df4689ce2f24c1429aace4c689da6f77166cabe"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.103/graduate-0.1.103-linux-arm64.tar.gz"
      sha256 "9743d4c4b7c6589dd3dee1821bda4dcb10385c17a3794b2c7d472bdf6d03549f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.103/graduate-0.1.103-linux-x86_64.tar.gz"
      sha256 "970c6355a98ca05f4a7fec31abdc2357ba59c9d78813cea5ab64821f6c3a4e45"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
