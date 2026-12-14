class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.104"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.104/frictionfit-0.1.104-macos-universal.tar.gz"
    sha256 "99859491991262ee6f9b6078029f86cbd830c7e378495cb9974691188708d03a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.104/frictionfit-0.1.104-linux-arm64.tar.gz"
      sha256 "588d6a689c753335a54564458932438102208781cd010cd67c483056b9b7940d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.104/frictionfit-0.1.104-linux-x86_64.tar.gz"
      sha256 "7c8a57f10d3f958f95b9978f72bc9b52ce04770d13ac080d9fce0915f04a91d6"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
