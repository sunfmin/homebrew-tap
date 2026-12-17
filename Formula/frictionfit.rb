class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.127"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.127/frictionfit-0.1.127-macos-universal.tar.gz"
    sha256 "cbf7ad7fece6bef084e361a3bc3b4f8c86125238c01eaa0cd7026e83b7088227"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.127/frictionfit-0.1.127-linux-arm64.tar.gz"
      sha256 "9b9dc711fd324ba9e91c57522a4000e01c362b3c95ec06c04a7328c5daf5d38c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.127/frictionfit-0.1.127-linux-x86_64.tar.gz"
      sha256 "844a4932ce8b7334cf8da4400dbffed9e43aea512574292a8e8410e2c7c10eaf"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
