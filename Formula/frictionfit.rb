class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.100"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.100/frictionfit-0.1.100-macos-universal.tar.gz"
    sha256 "2f7b36a8db500cdeca33dda01a6859092f655f0f9cd331027218c842c08bc31e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.100/frictionfit-0.1.100-linux-arm64.tar.gz"
      sha256 "29b37e9e7bdc6899ab804ca3574c915b6a6c47ed031187e6fe35ad26715b99ed"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.100/frictionfit-0.1.100-linux-x86_64.tar.gz"
      sha256 "05a4a6faf911898657d083662d43cf83d02f9920606c2649fdf3ba32057cc8bc"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
