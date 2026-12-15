class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.120"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.120/frictionfit-0.1.120-macos-universal.tar.gz"
    sha256 "c523e3217e4e28d1826fc235765dd776baab971edfa6e42a54ac874c1d843c66"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.120/frictionfit-0.1.120-linux-arm64.tar.gz"
      sha256 "fd7bbca617cad2366649de2810387d9ceefa938a404378aad6977bf5e0dfe817"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.120/frictionfit-0.1.120-linux-x86_64.tar.gz"
      sha256 "b93f0f44a652f54cfe096befd41a369574035ba64bb4eee072a43789c049dd98"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
