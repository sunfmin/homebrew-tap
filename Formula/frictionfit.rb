class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.145"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.145/frictionfit-0.1.145-macos-universal.tar.gz"
    sha256 "7c17b806d89a5a502f1f31939d1e53f035fb8c4a97458e11c78faa47fa0b0aee"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.145/frictionfit-0.1.145-linux-arm64.tar.gz"
      sha256 "983fcf84f96069124ab351f8a5c561ab82f3f0fb6230f8a18d850f6c728cf06a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.145/frictionfit-0.1.145-linux-x86_64.tar.gz"
      sha256 "b1950023e3397ba9ed400a15ff1eff166038f1c1297810cd4b4398fcc0325486"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
