class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.121"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.121/frictionfit-0.1.121-macos-universal.tar.gz"
    sha256 "7e2b96ce121beb8c65ed133bda0a094483dc0ac98b8be3afe68d9b7232b25677"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.121/frictionfit-0.1.121-linux-arm64.tar.gz"
      sha256 "08bfd625acd0a0d7f68f0389c0840240e372a4493393b92e4662d90883f72520"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.121/frictionfit-0.1.121-linux-x86_64.tar.gz"
      sha256 "1ec5cbaeeb01d94759e43f8b38e45d747f5f145bd9558ac8d5908204a640d67e"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
