class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.96"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.96/graduate-0.1.96-macos-universal.tar.gz"
    sha256 "e6043f4b08d909d3911822db058dbebc46d04bd2a6032b29a1b03f1f3cacec45"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.96/graduate-0.1.96-linux-arm64.tar.gz"
      sha256 "4d5b3f7c58a1d72835fe14dcf3486cb6dbabc9ec9d22f5a0f691024bead5684a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.96/graduate-0.1.96-linux-x86_64.tar.gz"
      sha256 "7518fa7a80763a75b68e6f223cea08b65d4fc8f680c9fbcce0dd89aded9c3dab"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
