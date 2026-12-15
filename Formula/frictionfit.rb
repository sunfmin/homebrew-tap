class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.112"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.112/frictionfit-0.1.112-macos-universal.tar.gz"
    sha256 "c0bb3e93cd0c6206c3467d6d75e2b9c5ea8e1f4a4636bb842ede2fa1d2a7b2c6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.112/frictionfit-0.1.112-linux-arm64.tar.gz"
      sha256 "389cf2ccafb7d4a36f8e0c17dc89ae1cd6b8d8e414b5c7be0cc199c9a3ebb05e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.112/frictionfit-0.1.112-linux-x86_64.tar.gz"
      sha256 "0d206fd7c8f6083d57db02a141b1f373415b82440d08f0f5b41a916c8265e772"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
