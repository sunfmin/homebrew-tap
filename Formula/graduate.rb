class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.100"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.100/graduate-0.1.100-macos-universal.tar.gz"
    sha256 "1fdb448d4e5d7ba700ce8a89e8f8f9ba06d82deccf309466a0d95bf73656905d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.100/graduate-0.1.100-linux-arm64.tar.gz"
      sha256 "8990d4e361a5d2ceedc79a92a02515bdbd08052ca3c278405ee82fb3ebca7988"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.100/graduate-0.1.100-linux-x86_64.tar.gz"
      sha256 "8bc6ace91b6fe7c199a09ad5f744f82b1c386d1534126329e0db8f4aa984ef2d"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
