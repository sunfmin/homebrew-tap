class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.105"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.105/frictionfit-0.1.105-macos-universal.tar.gz"
    sha256 "fcaefdc4d371ca7cfc26f3bb0911d318be205d66e83a1c1eaa51dea5088c519c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.105/frictionfit-0.1.105-linux-arm64.tar.gz"
      sha256 "f70e7e71ab6872585d94aa2cd71d65ac50036a33f3fa5df3e373d3feca586dcd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.105/frictionfit-0.1.105-linux-x86_64.tar.gz"
      sha256 "839c6c61ee373f4390d52c381fa88420032169ebeeefcf051171ba51bc6ec784"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
