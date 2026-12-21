class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.141"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.141/frictionfit-0.1.141-macos-universal.tar.gz"
    sha256 "bfe5e5afe87017533d3e8140444181cf929cf19762d64cf8fdaca87cbbf9b572"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.141/frictionfit-0.1.141-linux-arm64.tar.gz"
      sha256 "40f603a98758767735a35ec56e5cc1d59174a83fce76f9c5332e7d4118ccb911"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.141/frictionfit-0.1.141-linux-x86_64.tar.gz"
      sha256 "aa51a14d7ceaf7936f565f2eaf8e7652e8a9933f51a672ee7729bd66aba5401d"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
