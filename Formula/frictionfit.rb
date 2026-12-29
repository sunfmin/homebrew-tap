class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when asking which tools' help agents found lacking, or which tools they should have chosen and did not.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.153"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.153/frictionfit-0.1.153-macos-universal.tar.gz"
    sha256 "585cce4257e3338259bdb8b39b1b43d599653cf39ae30cb87c6bd2eb0be800b3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/frictionfit/releases/download/v0.1.153/frictionfit-0.1.153-linux-arm64.tar.gz"
      sha256 "d46d9f6206981dac2b410fc27140acee1ead2661090c5f7343533de40f08afca"
    end
    on_intel do
      url "https://github.com/sunfmin/frictionfit/releases/download/v0.1.153/frictionfit-0.1.153-linux-x86_64.tar.gz"
      sha256 "9ae7d60c5557142919029ebf9953173d6cf28eda7ff8d0bffb822cabddf747a7"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
