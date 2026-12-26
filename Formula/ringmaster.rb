class Ringmaster < Formula
  # audience: agent
  # agent-when: Use when asked to direct, coordinate or split coding work among several AI agents at once (Codex, agy, Claude Code), to hand a task to another agent CLI and get its report back, to have workers develop in parallel in Rex panes while you lead them, or to queue many tasks with dependencies and see them all through while the person is away.
  desc "Directs Codex, agy and Claude Code workers side by side in Rex panes"
  homepage "https://github.com/sunfmin/ringmaster"
  version "0.1.4"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/ringmaster-v0.1.4/ringmaster-0.1.4-macos-arm64.tar.gz"
    sha256 "6a75b3d66ac290637867be1e2800ee2ce113c925b9d14aa35f32d6a3dc19075c"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.4/ringmaster-0.1.4-linux-arm64.tar.gz"
      sha256 "88914f9261214730da60243468ff5b5dc31a6634e3fc99d5f718f1abce165729"
    end
    on_intel do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.4/ringmaster-0.1.4-linux-x86_64.tar.gz"
      sha256 "3a773dbfb289770af41949a69cffb761c1e5b5652d2ae6fd62a98531d552a15d"
    end
  end

  def install
    bin.install "ringmaster"
  end

  test do
    assert_equal "ringmaster #{version}", shell_output("#{bin}/ringmaster --version").strip
  end
end
