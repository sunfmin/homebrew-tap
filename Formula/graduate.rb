class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.97"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.97/graduate-0.1.97-macos-universal.tar.gz"
    sha256 "530bae80458d7ac910472a3f262c2d35a032572aeb84260b041d48dc49d1aeb1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.97/graduate-0.1.97-linux-arm64.tar.gz"
      sha256 "ba663b4c2e9249f0c2644e789745fbbe8451a8c896349b7d394a1555c5d00434"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.97/graduate-0.1.97-linux-x86_64.tar.gz"
      sha256 "4b76f407f73275ab8419ecf284d0d96b3b844d23f512569bbc7cc083b6d7623a"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
