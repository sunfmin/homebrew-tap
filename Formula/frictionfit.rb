class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.146"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.146/frictionfit-0.1.146-macos-universal.tar.gz"
    sha256 "b0da018d089a21ad0b9c3cbee19bea3bdbcbb3a2144df3b0886204c9a9dd3ae3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.146/frictionfit-0.1.146-linux-arm64.tar.gz"
      sha256 "eb3eaaffc45a20f3e6d1088c4939ad216bd127aa1f76688ab772a5bf78b68c7f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.146/frictionfit-0.1.146-linux-x86_64.tar.gz"
      sha256 "3aa051140d6a82d99fd560f6bdad4cab194daa521b81c9a3cac5d16951b86e0b"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
