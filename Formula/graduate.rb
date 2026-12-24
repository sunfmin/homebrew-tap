class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.120"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.120/graduate-0.1.120-macos-universal.tar.gz"
    sha256 "e24a4961e275b36399823fc81234d942853eea9cc89e314e65db82d80df2fb43"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.120/graduate-0.1.120-linux-arm64.tar.gz"
      sha256 "8bdb4c0fd7ad347f75a8047c1631a84942fca8af8a0fa05f1a0b4714e0c22315"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.120/graduate-0.1.120-linux-x86_64.tar.gz"
      sha256 "5dd156a661848f6e5e35f975e19aec434133fe1884cf66f046ac8ded2f792ddf"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
