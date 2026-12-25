class Ringmaster < Formula
  # audience: agent
  # agent-when: Use when asked to direct, coordinate or split coding work among several AI agents at once (Codex, agy, Claude Code), to hand a task to another agent CLI and get its report back, to have workers develop in parallel in Rex panes while you lead them, or to queue many tasks with dependencies and see them all through while the person is away.
  desc "Directs Codex, agy and Claude Code workers side by side in Rex panes"
  homepage "https://github.com/sunfmin/ringmaster"
  version "0.1.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/ringmaster-v0.1.0/ringmaster-0.1.0-macos-arm64.tar.gz"
    sha256 "863bf2702fc7266d877215a2c9b32d4cb9ff6b3fe782b3bc58da3edfc4489a5b"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.0/ringmaster-0.1.0-linux-arm64.tar.gz"
      sha256 "5aea05e6bc511e404721c67e81d92c9de9a33566f51e5f6daf1fc6d202f92801"
    end
    on_intel do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.0/ringmaster-0.1.0-linux-x86_64.tar.gz"
      sha256 "0fe371c8448bfc03b99dfc7f18717703c39b34d7bd3518f5cdd5968bc902e3fc"
    end
  end

  def install
    bin.install "ringmaster"
  end

  test do
    assert_equal "ringmaster #{version}", shell_output("#{bin}/ringmaster --version").strip
  end
end
