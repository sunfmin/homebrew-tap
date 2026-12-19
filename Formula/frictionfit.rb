class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.136"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.136/frictionfit-0.1.136-macos-universal.tar.gz"
    sha256 "081784928d7fd80e3d61bd73158ddd51aeb7d191f09b049eca7394d85a7adaad"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.136/frictionfit-0.1.136-linux-arm64.tar.gz"
      sha256 "8337e068b6a276a159c6d0640d6d36dc243224c03e5d4ac9400644c0416cab43"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.136/frictionfit-0.1.136-linux-x86_64.tar.gz"
      sha256 "2c098484dac531b8283f545128abd789cd41c5395117321c1dbf0abdac789b4b"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
