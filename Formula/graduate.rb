class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.104"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.104/graduate-0.1.104-macos-universal.tar.gz"
    sha256 "d1514789821cae351ba484bafb8040fb08413d24ab12b9c9d6919c24918c797f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.104/graduate-0.1.104-linux-arm64.tar.gz"
      sha256 "6c53bfc56710d6ce75e9e24acca84ce76d50963555edbc55cffe5464798b406f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.104/graduate-0.1.104-linux-x86_64.tar.gz"
      sha256 "22847a7bc22e418a8d0082e77c5a921ff9476f838babea846c1000cb0e5c9e9d"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
