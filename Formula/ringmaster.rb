class Ringmaster < Formula
  # audience: agent
  # agent-when: Use when asked to direct, coordinate or split coding work among several AI agents at once (Codex, agy, Claude Code), to hand a task to another agent CLI and get its report back, to have workers develop in parallel in Rex panes while you lead them, or to queue many tasks with dependencies and see them all through while the person is away.
  desc "Directs Codex, agy and Claude Code workers side by side in Rex panes"
  homepage "https://github.com/sunfmin/ringmaster"
  version "0.1.5"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/ringmaster-v0.1.5/ringmaster-0.1.5-macos-arm64.tar.gz"
    sha256 "470f4e0f23a546bc1597a39e37f5b04d7e1b00e8e74df7421306f47441b803fe"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.5/ringmaster-0.1.5-linux-arm64.tar.gz"
      sha256 "6d1e1b8d2a5d6c902542d961254141496ab2c47feda2aedc7259e0c758d76cc2"
    end
    on_intel do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.5/ringmaster-0.1.5-linux-x86_64.tar.gz"
      sha256 "ba6c862b997fbf7fe2ec44d6fd5280e10009cc2b91a314c7af19b88c0ec10db3"
    end
  end

  def install
    bin.install "ringmaster"
  end

  test do
    assert_equal "ringmaster #{version}", shell_output("#{bin}/ringmaster --version").strip
  end
end
