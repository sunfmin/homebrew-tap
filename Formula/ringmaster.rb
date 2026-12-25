class Ringmaster < Formula
  # audience: agent
  # agent-when: Use when asked to direct, coordinate or split coding work among several AI agents at once (Codex, agy, Claude Code), to hand a task to another agent CLI and get its report back, to have workers develop in parallel in Rex panes while you lead them, or to queue many tasks with dependencies and see them all through while the person is away.
  desc "Directs Codex, agy and Claude Code workers side by side in Rex panes"
  homepage "https://github.com/sunfmin/ringmaster"
  version "0.1.3"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/ringmaster-v0.1.3/ringmaster-0.1.3-macos-arm64.tar.gz"
    sha256 "d366a6d2f78fea62548460ac1d4011b4f2b3934ce66de11977b7f697421d36d5"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.3/ringmaster-0.1.3-linux-arm64.tar.gz"
      sha256 "ef195d979b0ce0075b93058357d5188acd47946d73be5239add42098af3f36af"
    end
    on_intel do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.3/ringmaster-0.1.3-linux-x86_64.tar.gz"
      sha256 "74fd9c8cb531507e3933303b381367c693275ed8d7036eda6ff7e4c9e76fcd3c"
    end
  end

  def install
    bin.install "ringmaster"
  end

  test do
    assert_equal "ringmaster #{version}", shell_output("#{bin}/ringmaster --version").strip
  end
end
