class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.132"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.132/frictionfit-0.1.132-macos-universal.tar.gz"
    sha256 "9316c3f30caf6cec47f1ffea10807bcc87515b95f927cc8517673646419d1af9"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.132/frictionfit-0.1.132-linux-arm64.tar.gz"
      sha256 "cbbdb1d84dea2c30e9b7c46bab3bebab9f322a2149883e741a3a535f43f32e64"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.132/frictionfit-0.1.132-linux-x86_64.tar.gz"
      sha256 "76147258f64b5db4aa941c0c6008b55aec6cf9579d0ec8a63d321e1404e01fce"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
