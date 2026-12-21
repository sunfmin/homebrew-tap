class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.140"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.140/frictionfit-0.1.140-macos-universal.tar.gz"
    sha256 "832718fc55459717d382c6526272dbbb9e6914083e9d913ec0f0509f6cfb0c0e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.140/frictionfit-0.1.140-linux-arm64.tar.gz"
      sha256 "12c0181871cfe34e9895b60028d95163b5f0805f09677f1e545008873c0c3287"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.140/frictionfit-0.1.140-linux-x86_64.tar.gz"
      sha256 "e57cac0f1ae4282faaf00e7b3db422a7b3f36448d12a80b41fdb893beb2de2fc"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
