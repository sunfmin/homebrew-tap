class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.106"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.106/graduate-0.1.106-macos-universal.tar.gz"
    sha256 "8a51dac40e1788abbde34174899db61a039a35d431b855dc3ce609e935dae4ec"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.106/graduate-0.1.106-linux-arm64.tar.gz"
      sha256 "7323ecae4b5fed3218d68f9c5dd2bd7b17e38b51bce167fe12bda3a9a516133a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.106/graduate-0.1.106-linux-x86_64.tar.gz"
      sha256 "b57d15205d1668779ad8bc1567525f00f48c8e2ae6583444c96f76bfe0f5f85a"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
