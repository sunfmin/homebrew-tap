class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.109"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.109/frictionfit-0.1.109-macos-universal.tar.gz"
    sha256 "af0837910b35aad5858302432a3bb9f165f6a4eb719af610309e68c91c3d734b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.109/frictionfit-0.1.109-linux-arm64.tar.gz"
      sha256 "234c77d18bce38caae40145c27a1c7806032ef6729fa6c9c1cd57729fbf8866a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.109/frictionfit-0.1.109-linux-x86_64.tar.gz"
      sha256 "9d3b3127ae7d52a5bd9f3d38e4a3db991f683d72fe633e63e0a4b9d68c39f323"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
