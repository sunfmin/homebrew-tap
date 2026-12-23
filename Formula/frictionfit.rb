class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.142"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.142/frictionfit-0.1.142-macos-universal.tar.gz"
    sha256 "f9e79ee6724cb3b65fbed3c71a188ed92d057fc20c1391d8daaa2627de837df9"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.142/frictionfit-0.1.142-linux-arm64.tar.gz"
      sha256 "50984bd7d2ed9b83f3f8e0ab026f608edcf01e3eccf991a9545ab97b095daa66"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.142/frictionfit-0.1.142-linux-x86_64.tar.gz"
      sha256 "9d1397a75b2af414b5b9094d05d51c1a0cdbcabc3fee3630bca71eb21ed4c309"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
