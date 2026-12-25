class Ringmaster < Formula
  # audience: agent
  # agent-when: Use when asked to direct, coordinate or split coding work among several AI agents at once (Codex, agy, Claude Code), to hand a task to another agent CLI and get its report back, to have workers develop in parallel in Rex panes while you lead them, or to queue many tasks with dependencies and see them all through while the person is away.
  desc "Directs Codex, agy and Claude Code workers side by side in Rex panes"
  homepage "https://github.com/sunfmin/ringmaster"
  version "0.1.1"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/ringmaster-v0.1.1/ringmaster-0.1.1-macos-arm64.tar.gz"
    sha256 "7d7e117f88cbfa21bc42f31a6d9d5319459448f35a44d558188ccc1d5d357268"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.1/ringmaster-0.1.1-linux-arm64.tar.gz"
      sha256 "b3d07dffecf23755081f89760a9a0fd50e669d2abd4d6fe7b83911297acc7c19"
    end
    on_intel do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.1/ringmaster-0.1.1-linux-x86_64.tar.gz"
      sha256 "2f5f483633c1d23d9c134813f0e48a17e381600c3a0d22d15a10738c5d961f3c"
    end
  end

  def install
    bin.install "ringmaster"
  end

  test do
    assert_equal "ringmaster #{version}", shell_output("#{bin}/ringmaster --version").strip
  end
end
