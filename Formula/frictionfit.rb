class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.117"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.117/frictionfit-0.1.117-macos-universal.tar.gz"
    sha256 "7bf4a77ad8c51f141b3864b8c208faaebe491866b694175fc78753eb3704e23a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.117/frictionfit-0.1.117-linux-arm64.tar.gz"
      sha256 "dcf280d7399b93351fae095c0cfaf084b091b58dd684e6f8d6f7e459a9f1c112"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.117/frictionfit-0.1.117-linux-x86_64.tar.gz"
      sha256 "2c17da15959d6d4e7c759cc3040db7145d390ca52424e8a8f5b9d50f84318fc1"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
