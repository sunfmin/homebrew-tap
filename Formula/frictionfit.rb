class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.99"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.99/frictionfit-0.1.99-macos-universal.tar.gz"
    sha256 "c6d49fd3e11fae2036fd7a05acdeda75d47465eb5b5bb8d5131bd4b010f429c8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.99/frictionfit-0.1.99-linux-arm64.tar.gz"
      sha256 "1da18a7dd302ce2b937d40f4ba13c206ee299258aeafbbf0282d322e0f301485"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.99/frictionfit-0.1.99-linux-x86_64.tar.gz"
      sha256 "2d78c2497e65d6043c5892190caf1229dd2997b7a0e0f5116988edc13604b035"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
