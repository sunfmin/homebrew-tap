class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.114"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.114/graduate-0.1.114-macos-universal.tar.gz"
    sha256 "ba49b088c7c30e8664fae7f658d06c974482226502d494a0c9bff3abb0c06722"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.114/graduate-0.1.114-linux-arm64.tar.gz"
      sha256 "c3b1b321b0ef2c2a1125f5cbe49cd63417b5989accf9894d9f74b4c022396442"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.114/graduate-0.1.114-linux-x86_64.tar.gz"
      sha256 "68c72102cd22dff09b6675242414afdee9fa88fae3344c21ad57f21a49ecddf9"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
