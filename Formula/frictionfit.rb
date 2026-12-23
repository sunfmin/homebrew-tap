class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.143"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.143/frictionfit-0.1.143-macos-universal.tar.gz"
    sha256 "926a93984e5c0fc6e9f4000e891d23ee09a205543b416eb1b95e6f19dca66aca"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.143/frictionfit-0.1.143-linux-arm64.tar.gz"
      sha256 "7dfc11e8a65446507425f4d7d801a96e4881a5e2a7b6037c6795ecbaff88bdaf"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.143/frictionfit-0.1.143-linux-x86_64.tar.gz"
      sha256 "2529ff8553660a2f6329766097f6deaccce7aa5c53e4f7bf90722501ee32832d"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
