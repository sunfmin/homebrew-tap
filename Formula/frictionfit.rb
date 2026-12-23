class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.144"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.144/frictionfit-0.1.144-macos-universal.tar.gz"
    sha256 "fc766421359b86982730740c5d2ef470c4d6bdbb857c382eedb2bf53d014398b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.144/frictionfit-0.1.144-linux-arm64.tar.gz"
      sha256 "9b3bea50268c7cf8f1d7575696bdb07044afd889602870697e28f4727c14433a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.144/frictionfit-0.1.144-linux-x86_64.tar.gz"
      sha256 "f5929e867015af6b75ea2819eefd252c901b4b57baf6f1a13394d998a720f506"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
