class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.130"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.130/frictionfit-0.1.130-macos-universal.tar.gz"
    sha256 "b2b1b6a7716077c93c54513083fa283b5929afda9d333d9916a2d7a079df841c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.130/frictionfit-0.1.130-linux-arm64.tar.gz"
      sha256 "04840c051cf805a6c6635f05ee578273355c507ba46a5f68d70034f646a7dec7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.130/frictionfit-0.1.130-linux-x86_64.tar.gz"
      sha256 "749ec3195f7c374092470d42d1fb1a6f7fbcf49d352069c63e3e770d86b92a5f"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
