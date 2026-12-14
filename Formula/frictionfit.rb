class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.98"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.98/frictionfit-0.1.98-macos-universal.tar.gz"
    sha256 "e0bc07f4db18d220ce3db3d23fb49f744824626ec7ec7bc7b5268b8ac09b02f5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.98/frictionfit-0.1.98-linux-arm64.tar.gz"
      sha256 "6f66d9cf62b451d069c60a79b9c6b8c81600d119d214e5e103150165892ba9ef"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.98/frictionfit-0.1.98-linux-x86_64.tar.gz"
      sha256 "97a339f066f7462d854b0691e9987fb098c4d54a8f2a85238be899b92ab72fb3"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
