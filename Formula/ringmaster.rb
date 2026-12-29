class Ringmaster < Formula
  # audience: agent
  # agent-when: Use when splitting work among several AI agents at once, handing a task to another agent CLI, or queueing tasks to run unattended.
  desc "Directs Codex, agy and Claude Code workers side by side in Rex panes"
  homepage "https://github.com/sunfmin/ringmaster"
  version "0.1.8"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/ringmaster-v0.1.8/ringmaster-0.1.8-macos-arm64.tar.gz"
    sha256 "27b2660c794584779177dea1948642f009dc0cbef3b229c1785e7007d5308fe6"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.8/ringmaster-0.1.8-linux-arm64.tar.gz"
      sha256 "d5ebea2befe948fc3e0e72b157d22e66d021cdce6eef38caa3df0a8b0702aaee"
    end
    on_intel do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.8/ringmaster-0.1.8-linux-x86_64.tar.gz"
      sha256 "061d98c0885a64a9d3fdc13475951594dcaff05cdcabeaa7c153f588626e3ef0"
    end
  end

  def install
    bin.install "ringmaster"
  end

  test do
    assert_equal "ringmaster #{version}", shell_output("#{bin}/ringmaster --version").strip
  end
end
