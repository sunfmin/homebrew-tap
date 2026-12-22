class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.118"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.118/graduate-0.1.118-macos-universal.tar.gz"
    sha256 "9f32de8904470f9dffd4e3b6672b7f28a6a3dd7a24ab01aa25b1aa6f3e0e1456"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.118/graduate-0.1.118-linux-arm64.tar.gz"
      sha256 "cece12cd97a497e2f34fc081749a11c9b4c460566c8276fa41fed9a38f79cdd2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.118/graduate-0.1.118-linux-x86_64.tar.gz"
      sha256 "1be74abfa2d4ed852cc1f1a26f6d4fb9be0d1e2c2ef8ef7fcccfae74ee896cf9"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
