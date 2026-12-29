class Rollcall < Formula
  # audience: agent
  # agent-when: Use when running a project's checks from its rollcall.toml, or when asked which tests ran, where, and which were never run for a commit.
  desc "Shows which of a project's checks ran, where, and which did not"
  homepage "https://github.com/sunfmin/rollcall"
  version "0.1.1"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/rollcall-v0.1.1/rollcall-0.1.1-macos-arm64.tar.gz"
    sha256 "f6ff780009cadef393538b5843269f7dfd98ad4de091052654afd44eb8526bac"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/rollcall/releases/download/v0.1.1/rollcall-0.1.1-linux-arm64.tar.gz"
      sha256 "8eb8fd69e25bdbc31c7cf264599b90565c87c9f4f8924b826904804ce2041041"
    end
    on_intel do
      url "https://github.com/sunfmin/rollcall/releases/download/v0.1.1/rollcall-0.1.1-linux-x86_64.tar.gz"
      sha256 "0ec2b97d6c54c585a3eb6d324e95975e45cee39a09a1772271f6725e7991be8f"
    end
  end

  def install
    bin.install "rollcall"
  end

  test do
    assert_equal "rollcall #{version}", shell_output("#{bin}/rollcall --version").strip
  end
end
