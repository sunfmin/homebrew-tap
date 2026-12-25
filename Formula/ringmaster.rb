class Ringmaster < Formula
  # audience: agent
  # agent-when: Use when asked to direct, coordinate or split coding work among several AI agents at once (Codex, agy, Claude Code), to hand a task to another agent CLI and get its report back, to have workers develop in parallel in Rex panes while you lead them, or to queue many tasks with dependencies and see them all through while the person is away.
  desc "Directs Codex, agy and Claude Code workers side by side in Rex panes"
  homepage "https://github.com/sunfmin/ringmaster"
  version "0.1.2"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/ringmaster-v0.1.2/ringmaster-0.1.2-macos-arm64.tar.gz"
    sha256 "e46ce4b2b92d62f338fad10999baca2d6b48cfd9795b7a291b5b62684d07eee2"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.2/ringmaster-0.1.2-linux-arm64.tar.gz"
      sha256 "b824a19b15271587cf5a789bb22d48f36dc5e9f7084c19473b335a48bcdb4140"
    end
    on_intel do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.2/ringmaster-0.1.2-linux-x86_64.tar.gz"
      sha256 "9aa14f278083bfd08476311f0a40fa771f6052f10ff1621b25dd9f2647f84ebf"
    end
  end

  def install
    bin.install "ringmaster"
  end

  test do
    assert_equal "ringmaster #{version}", shell_output("#{bin}/ringmaster --version").strip
  end
end
