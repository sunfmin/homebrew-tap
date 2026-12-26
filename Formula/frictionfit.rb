class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.151"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.151/frictionfit-0.1.151-macos-universal.tar.gz"
    sha256 "54960af1f0c32340ebf423ab4228ec64143022878bbb5a27311eed85e2903b86"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.151/frictionfit-0.1.151-linux-arm64.tar.gz"
      sha256 "6d6d2990261d6801c82091b477f001d0e9e62252891b8cd8d39eada1256d68a3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.151/frictionfit-0.1.151-linux-x86_64.tar.gz"
      sha256 "ea782c62cd05efd90268c2e4fd61009fb8184942fa7bda0d8be1ca00a2fab2a8"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
