class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.138"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.138/frictionfit-0.1.138-macos-universal.tar.gz"
    sha256 "10bda2d1cf871a06f5d0708ca59ee88f62f205355e0632e91f3a567a12bef3e7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.138/frictionfit-0.1.138-linux-arm64.tar.gz"
      sha256 "01614de0917b93d5022d19565cf3ffb874d16bd7a8286decb1c94c37b8556138"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.138/frictionfit-0.1.138-linux-x86_64.tar.gz"
      sha256 "1933d9b422ba8cc3dd750758ec8fcacc3b15d6fcc6825643df4261eaf9441289"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
