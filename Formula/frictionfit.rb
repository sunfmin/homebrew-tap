class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.114"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.114/frictionfit-0.1.114-macos-universal.tar.gz"
    sha256 "6312f5953847a04dcdf88b89eff894f212e2d7992baa76d96cc4cde33adaa72f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.114/frictionfit-0.1.114-linux-arm64.tar.gz"
      sha256 "45ad680597f1a56d16f58816e5dd8ec307c3b87fee53cadb2709ff6bfa39aecd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.114/frictionfit-0.1.114-linux-x86_64.tar.gz"
      sha256 "601651c6cfb55cdd7c6d7eddd271f73222325beca1e5480c8eb599739325d6a6"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
