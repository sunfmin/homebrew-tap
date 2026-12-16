class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.108"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.108/graduate-0.1.108-macos-universal.tar.gz"
    sha256 "804c2fe497aab5c20b7889c454770d81570d529498e4b326652bee23503f0a83"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.108/graduate-0.1.108-linux-arm64.tar.gz"
      sha256 "1ccdb08d4889f382d99c66454c5ffcc9ababd6d2e50c61ab9d967ff6acd58c0e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.108/graduate-0.1.108-linux-x86_64.tar.gz"
      sha256 "c2397645688bcc357b1747c7e43e6f3cadfcb009315e4adf6000d6d76bf17788"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
