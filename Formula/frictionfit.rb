class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.129"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.129/frictionfit-0.1.129-macos-universal.tar.gz"
    sha256 "ebaacddf203b6352a99c08349c325ebd16b5efc847ad12d6a5e650c55da3ae89"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.129/frictionfit-0.1.129-linux-arm64.tar.gz"
      sha256 "3f9a9ac446408da762f3616d9b7dca3b96cd6f7816110b4ae8dae1f30ce9e22d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.129/frictionfit-0.1.129-linux-x86_64.tar.gz"
      sha256 "3c38a41f57ed2b8fa7ba5ada6497d39f4de7cc46d40ba8e25fa59fd7332a0f55"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
