class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.98"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.98/graduate-0.1.98-macos-universal.tar.gz"
    sha256 "8af853991edfea77160797e2a4259ff8d77c82d41fcde6d4a665676f58d87852"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.98/graduate-0.1.98-linux-arm64.tar.gz"
      sha256 "06bf204557c710a9e79b27136192de8ed8ffb22c3afb92931cf850c245fc61ed"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.98/graduate-0.1.98-linux-x86_64.tar.gz"
      sha256 "065db367021b3de6714abc49bc24ff9fc03f72ac9af523e756e1d8ade58266fc"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
