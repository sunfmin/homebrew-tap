class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.150"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.150/frictionfit-0.1.150-macos-universal.tar.gz"
    sha256 "2695acc9d47e8e1db10714bb31a7f189a0c94dd5010d213bd777e53f93ac5fcb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.150/frictionfit-0.1.150-linux-arm64.tar.gz"
      sha256 "5312d3601a8c951de0ea462a56af15c066730a0fa5941754cf54133883aaedd6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.150/frictionfit-0.1.150-linux-x86_64.tar.gz"
      sha256 "b24a01d7704d0ab5a223b13f01b966b6e68b1b8dd3edd1c7fb9a35e46539f567"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
