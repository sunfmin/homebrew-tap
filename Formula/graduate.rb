class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.105"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.105/graduate-0.1.105-macos-universal.tar.gz"
    sha256 "36716f92815d20152a82f32435d0e1bb4f84d9e9c8776ff59a691f3b43573c27"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.105/graduate-0.1.105-linux-arm64.tar.gz"
      sha256 "831f1bd531c1b7d172a38db2eca43a80aed2c4dcfc36c92d4fa0fc1f5c851ab2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.105/graduate-0.1.105-linux-x86_64.tar.gz"
      sha256 "f4238cfb8960c1c09ac7618629e00ced80595ce93ce08eeeb29ed2966c68c546"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
