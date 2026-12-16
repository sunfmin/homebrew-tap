class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.122"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.122/frictionfit-0.1.122-macos-universal.tar.gz"
    sha256 "c85d5341fc72d487c4bcf4bb6cec5a697318d5e48e85d6f57e3953faa13718e6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.122/frictionfit-0.1.122-linux-arm64.tar.gz"
      sha256 "d16b0df68f064b70f4b43fb0508d8f999c955327e0e9db4c0ddcd4743d6cc9f1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.122/frictionfit-0.1.122-linux-x86_64.tar.gz"
      sha256 "7de44d2c2a06f5478cac7a7648fba763b3f551fb3468343b979153de84250736"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
