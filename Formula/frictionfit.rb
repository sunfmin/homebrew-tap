class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.111"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.111/frictionfit-0.1.111-macos-universal.tar.gz"
    sha256 "d17445183845dbe6995a10949fcf479236cc62a94780f4f7ce832d35189acaee"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.111/frictionfit-0.1.111-linux-arm64.tar.gz"
      sha256 "3c7bb1012b2b6a4dafbc3a93141be22f909d318c4f07d77f09d98eabe70f2358"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.111/frictionfit-0.1.111-linux-x86_64.tar.gz"
      sha256 "9892e89a522d14335760e7fb7a549bfd4ccc098545a08caa39a34bc671982539"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
