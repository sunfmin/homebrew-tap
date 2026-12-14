class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.103"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.103/frictionfit-0.1.103-macos-universal.tar.gz"
    sha256 "31ec3c90da006ec60836038ea9fb1cbaeec48dc624d21f9faf578394070ab3ac"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.103/frictionfit-0.1.103-linux-arm64.tar.gz"
      sha256 "7c34039045a834ac45f199381da3db7ae62fe80b5b99cbd3a8bbfbdc4b56ab15"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.103/frictionfit-0.1.103-linux-x86_64.tar.gz"
      sha256 "74595e3018710f7dda90484b0ec89621b5497fdba0c9aa8f7e56f8f81035a4ac"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
