class Rollcall < Formula
  # audience: agent
  # agent-when: Use when running a project's checks from its rollcall.toml, or when asked which tests ran, where, and which were never run for a commit.
  desc "Shows which of a project's checks ran, where, and which did not"
  homepage "https://github.com/sunfmin/rollcall"
  version "0.1.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/rollcall-v0.1.0/rollcall-0.1.0-macos-arm64.tar.gz"
    sha256 "eaa5a40d485c8e7d8839a756a2df161b8e2c387ea0065e74557a7fdf7c46c313"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/rollcall/releases/download/v0.1.0/rollcall-0.1.0-linux-arm64.tar.gz"
      sha256 "c11de0d913d3dd4981f9e470906b31c455088acbcfb5c5bcb8a125f1461ac371"
    end
    on_intel do
      url "https://github.com/sunfmin/rollcall/releases/download/v0.1.0/rollcall-0.1.0-linux-x86_64.tar.gz"
      sha256 "fc94df0bab4a3c125d542849db9b9e5616b049477ef866299f18a36cfaff298c"
    end
  end

  def install
    bin.install "rollcall"
  end

  test do
    assert_equal "rollcall #{version}", shell_output("#{bin}/rollcall --version").strip
  end
end
