class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.124"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.124/frictionfit-0.1.124-macos-universal.tar.gz"
    sha256 "a8fc580fac30492ec93a655ffb0585977f9173e75f513246ced5251234ed399a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.124/frictionfit-0.1.124-linux-arm64.tar.gz"
      sha256 "5062eb8e91fae9fdb05d74bfd83da36710a2b9d9e6f456ab93804f380a311136"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.124/frictionfit-0.1.124-linux-x86_64.tar.gz"
      sha256 "528c3f323afd0c32e96c5ac89bd0c327b329bff96043863f876bd484bec06101"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
