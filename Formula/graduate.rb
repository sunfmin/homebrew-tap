class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.99"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.99/graduate-0.1.99-macos-universal.tar.gz"
    sha256 "f2b7afc2842c170bc42b700a9c81faf25f91125aa285eb96d8e46908fb489bbe"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.99/graduate-0.1.99-linux-arm64.tar.gz"
      sha256 "0f8ab7cf0e7f6a67a80daadada4be44892f106cd52d9df2c73da2f78ddd41339"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.99/graduate-0.1.99-linux-x86_64.tar.gz"
      sha256 "b4bc840050ec444c099a606d8a4402d259c8f70c22f89fadc0b3224c4e3b8eb5"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
