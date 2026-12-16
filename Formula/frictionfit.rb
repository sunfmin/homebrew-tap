class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.123"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.123/frictionfit-0.1.123-macos-universal.tar.gz"
    sha256 "4f59a674819e24848b524e200985290ee321d1b59e92f09b2ccb5eee8c31bf8b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.123/frictionfit-0.1.123-linux-arm64.tar.gz"
      sha256 "df8fa0207c2f5ae2e9031506fe570c6a75030b41a37e6ad45922b8467e425d5e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.123/frictionfit-0.1.123-linux-x86_64.tar.gz"
      sha256 "d038c5b891e82aa294645e8729486abca5a74c4867483442119fa0b042cbffc2"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
