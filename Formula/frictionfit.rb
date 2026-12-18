class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.131"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.131/frictionfit-0.1.131-macos-universal.tar.gz"
    sha256 "cf44e3625b3340c49b133be0bd98949bdcd8dce8d31872a503fa29d40ab01372"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.131/frictionfit-0.1.131-linux-arm64.tar.gz"
      sha256 "36b9b94432f7e6c59e75ad8b65d72a26c8732b60d93a154c7a7d79d4d75e4555"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.131/frictionfit-0.1.131-linux-x86_64.tar.gz"
      sha256 "d57c7098103bb49700b8544a2edfde373fab848aff080436b9f91c5ebbdab93d"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
