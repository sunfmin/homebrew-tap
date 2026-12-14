class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.110"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.110/frictionfit-0.1.110-macos-universal.tar.gz"
    sha256 "e54073c36436c549fa044583722ee59727251b7baebdc2bc2c4b9b475ccdf5df"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.110/frictionfit-0.1.110-linux-arm64.tar.gz"
      sha256 "a4cec27ae811a6afd76681c24e5a108923194785fabb9377ab47a92dfaea9148"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.110/frictionfit-0.1.110-linux-x86_64.tar.gz"
      sha256 "92d1dd6aa33735be86b2eef3eff8c42e4c6fbeb2eeaabe5c412fd7e312ad8360"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
