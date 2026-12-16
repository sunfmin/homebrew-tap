class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.110"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.110/graduate-0.1.110-macos-universal.tar.gz"
    sha256 "0251a00e78831488038ba379bea67e3062e4d5f3add7425d668f6787532ba694"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.110/graduate-0.1.110-linux-arm64.tar.gz"
      sha256 "0e917ffb540960f4aedb64b54c62353d94db9edd1227185451e9257e4e02b291"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.110/graduate-0.1.110-linux-x86_64.tar.gz"
      sha256 "6ba65c1f961d8560fdf5062d243372230625e336f38dab814bc5af446e7af39b"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
