class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.113"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.113/graduate-0.1.113-macos-universal.tar.gz"
    sha256 "79e372d3603cc4cd82d7990fc83c160eaed9c394d268b48b241fd462baf432bd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.113/graduate-0.1.113-linux-arm64.tar.gz"
      sha256 "292c8e729f9b8183655f7a2d0c7761a0dcefe5debe81e9da7537fb01ee1ede44"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.113/graduate-0.1.113-linux-x86_64.tar.gz"
      sha256 "eab191ca508d46cb35ee1f5c4d24d18c42d92b9f574da511ef71ccf203e68f34"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
