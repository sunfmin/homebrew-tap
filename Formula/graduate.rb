class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.117"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.117/graduate-0.1.117-macos-universal.tar.gz"
    sha256 "92f2bdf635d855934ecadd38dfa220be63db0fabe211242ebdc7d3a8f1acf5fe"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.117/graduate-0.1.117-linux-arm64.tar.gz"
      sha256 "ac92891b6f10bdf609f705d57a6bd24473d5cbbda45900d00622a9d93e51428e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.117/graduate-0.1.117-linux-x86_64.tar.gz"
      sha256 "40873a02950ca974faa06d1a49f8c0c6b4e6d518eae56d5b93178c6cbc5fcbe2"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
