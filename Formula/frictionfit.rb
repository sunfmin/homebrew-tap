class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when asking which tools' help agents found lacking, or which tools they should have chosen and did not.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.152"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.152/frictionfit-0.1.152-macos-universal.tar.gz"
    sha256 "ab96e013fa66c50a12dc0c4fda8bce86909a53a0131cdd388c638dcb798cee22"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.152/frictionfit-0.1.152-linux-arm64.tar.gz"
      sha256 "77ebb19c130d78fef28a59881c46d10a5a22038ae5a5f3d3979203bf82916619"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.152/frictionfit-0.1.152-linux-x86_64.tar.gz"
      sha256 "eba68eacf7466a75fce3d8e8231d4ea4ef1ea95b118f949c0e5884ff2c916931"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
