class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.149"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.149/frictionfit-0.1.149-macos-universal.tar.gz"
    sha256 "50428dd9322543350c2b294e756101c795c0530434673617bdb9d6328ce8c212"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.149/frictionfit-0.1.149-linux-arm64.tar.gz"
      sha256 "f0857e873e588833cae27b989a2d4b0d303f84f7e6214e839c75341b8b5301ce"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.149/frictionfit-0.1.149-linux-x86_64.tar.gz"
      sha256 "24025a8b66b01b3efef86a2f70781aae917a05854a6a634f887be31b86f39c49"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
