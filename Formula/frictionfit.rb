class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.118"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.118/frictionfit-0.1.118-macos-universal.tar.gz"
    sha256 "3d91e93949fd2e695cfea1719da9651ecb9167823b22136f1aaba204f3df761b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.118/frictionfit-0.1.118-linux-arm64.tar.gz"
      sha256 "a2ac8678570db90549135aa5aa8f28f236b94109c449d0b5476fcefbb3d4c8ff"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.118/frictionfit-0.1.118-linux-x86_64.tar.gz"
      sha256 "cef652c7e5e6f785eb7d92ce0930d0111a99a5b79ed48a11c0f3fb5b5955bc83"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
