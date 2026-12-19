class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.137"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.137/frictionfit-0.1.137-macos-universal.tar.gz"
    sha256 "7a5321f0397636d15efa81266ff6f1831c696f9fc272cc8f872d364ebce2c913"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.137/frictionfit-0.1.137-linux-arm64.tar.gz"
      sha256 "dddaabad4ca6a7e7837e7e16ba6966a913e4038d27f26df98ee7066e7acee8fa"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.137/frictionfit-0.1.137-linux-x86_64.tar.gz"
      sha256 "6c4693db66281c84ebbb61287bd96e3f9e90a860afea567bad7ea48728ac35a2"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
