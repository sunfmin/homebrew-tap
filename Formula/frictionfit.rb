class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.97"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.97/frictionfit-0.1.97-macos-universal.tar.gz"
    sha256 "7fbfb72631637c9bfbb6462a9c9b658582cee72a374be350febb3c0ec2c74920"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.97/frictionfit-0.1.97-linux-arm64.tar.gz"
      sha256 "db3e6d510651aea74e20e0e304bb3286410ec367fe499b77454d0353a7a0a713"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.97/frictionfit-0.1.97-linux-x86_64.tar.gz"
      sha256 "430f636ec2e7d043fe0366fe9aab5bbf97d2563ad64be7148fb26e5153df828f"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
