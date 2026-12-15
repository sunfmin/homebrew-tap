class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.102"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.102/graduate-0.1.102-macos-universal.tar.gz"
    sha256 "cb144ee87b86059ae1c497474531e857a67ae7fbdf247d0399659495dd83ee3e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.102/graduate-0.1.102-linux-arm64.tar.gz"
      sha256 "d8d83a4d1bd24bfa50524b4317ca04c11021837cd2fe10c7236ed12384c50902"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.102/graduate-0.1.102-linux-x86_64.tar.gz"
      sha256 "442f4fd9607b6e11230509e94ddc6066a27381888a35ddc0ac1fd730003cbce4"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
