class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.115"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.115/frictionfit-0.1.115-macos-universal.tar.gz"
    sha256 "65ce1fad7c2f799322447acae30e5f1ee00f0aaefba204fed9b141e18a87dd9c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.115/frictionfit-0.1.115-linux-arm64.tar.gz"
      sha256 "ff80173eb17552cafa18c86860f48c0d0d37082a6ae4d48be154fe9e177b742c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.115/frictionfit-0.1.115-linux-x86_64.tar.gz"
      sha256 "409ce67904609ab6bea6b60ef197eda27fa8e211189ea864d8c5ee3c1f811def"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
