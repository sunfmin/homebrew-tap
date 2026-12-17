class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.112"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.112/graduate-0.1.112-macos-universal.tar.gz"
    sha256 "1048410d8e81a23f7297142d9f356cb5aa1bd8979d06f3940bcaa4ded3d0122a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.112/graduate-0.1.112-linux-arm64.tar.gz"
      sha256 "74296be82b1b74cd2545e20cd535ed3d571aa2d3b4ce180581103e1f7799a2ba"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.112/graduate-0.1.112-linux-x86_64.tar.gz"
      sha256 "03c2fe9c78cfdc57ff8510e3ccd0e7143991a0d823a47bad479f22ee00f53037"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
