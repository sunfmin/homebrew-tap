class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.101"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.101/frictionfit-0.1.101-macos-universal.tar.gz"
    sha256 "bca393583e1f47132a6f77b01c4ccbd9056945dc037cd13f31a700bcb78d3a85"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.101/frictionfit-0.1.101-linux-arm64.tar.gz"
      sha256 "fc1c32cfa10a84864424fa62675c413d9d41e935cadd510742dce4b883058787"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.101/frictionfit-0.1.101-linux-x86_64.tar.gz"
      sha256 "03234b2b84e2c3146e5b714c7772c4847dee237b95e0db2539071a98b2b0ebe8"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
