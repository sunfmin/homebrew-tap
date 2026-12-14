class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.107"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.107/frictionfit-0.1.107-macos-universal.tar.gz"
    sha256 "36d7adf669027c2db5b6ecd89493bbc5b665578e7daedf87aea7b748be6a57b1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.107/frictionfit-0.1.107-linux-arm64.tar.gz"
      sha256 "0e9ccbcaf8f294bdf5583c6429b3411e35e7bed0be060e4df65c4e07330bb504"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.107/frictionfit-0.1.107-linux-x86_64.tar.gz"
      sha256 "6f58de805111c1974509477891af56e468dc929c12e0990e0fe3813801aaf157"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
