class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.125"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.125/frictionfit-0.1.125-macos-universal.tar.gz"
    sha256 "7ed657926c801fa6ab9b160eb9d0e5452a31f0e06bf7557f3e54664a0bc9a0bb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.125/frictionfit-0.1.125-linux-arm64.tar.gz"
      sha256 "74ba7ffe9e64938dbaa17e05a7f67ad980c85d58a44f9f00f7f8a253c7556f6e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.125/frictionfit-0.1.125-linux-x86_64.tar.gz"
      sha256 "2bea44fa2cbbd20e6fdd88be394951889e8e9b3fe5b4640d6992bc696cddc11f"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
