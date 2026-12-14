class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.95"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.95/graduate-0.1.95-macos-universal.tar.gz"
    sha256 "a2c7cf995a2da4fdfa9cd9bcfb00cec0d0f64bf51e028e29eec97f2eb9ff1375"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.95/graduate-0.1.95-linux-arm64.tar.gz"
      sha256 "8632527bd254accb5cae9d7b5d15c5fddd08f995ed012a2d34269c428e07f6c6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.95/graduate-0.1.95-linux-x86_64.tar.gz"
      sha256 "b1b3ca5f3c2c03472e22180ef4c0125564f90e261d2134a90ef3d22c06044a97"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
