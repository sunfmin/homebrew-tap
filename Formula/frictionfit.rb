class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.119"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.119/frictionfit-0.1.119-macos-universal.tar.gz"
    sha256 "77056534886f5c8ec4a2da3b7ad4fc1f6d6b22a3ef933d97fdf6ec80990d8825"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.119/frictionfit-0.1.119-linux-arm64.tar.gz"
      sha256 "b170e73ecf0ac6b9b6b58448927262a0154c7a298050aef82064921933ed429e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.119/frictionfit-0.1.119-linux-x86_64.tar.gz"
      sha256 "2ecc0cdc201060ca7345d9f4a6b39c01ca1069ea4b87ca63c9614c9c496d35ec"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
