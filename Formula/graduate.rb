class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.115"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.115/graduate-0.1.115-macos-universal.tar.gz"
    sha256 "c2b46223a410ecb95c4040030766212d7b3d4874a5e09c2ecb94a07480ac481a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.115/graduate-0.1.115-linux-arm64.tar.gz"
      sha256 "27a75374785de86a6826d813d7da9a8f9812f1b1279a98781966461ef6b860e1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.115/graduate-0.1.115-linux-x86_64.tar.gz"
      sha256 "767f6e4e2d67695fb220bc0f5bde913701673c9172a0143fb6916c8d4438df56"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
