class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.111"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.111/graduate-0.1.111-macos-universal.tar.gz"
    sha256 "cd643dd43ca5cff9778cdfbad8934814111618d84d0a324c32c5865f3b1ea00f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.111/graduate-0.1.111-linux-arm64.tar.gz"
      sha256 "4453704bb13bd40b4e9ba2b43d90912899956668aada78b15cbf79ffa2c4823b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.111/graduate-0.1.111-linux-x86_64.tar.gz"
      sha256 "f14719dca5679326564c427839320473f47d63111d55acb58cf2e142d9e0a67a"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
