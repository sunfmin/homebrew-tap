class Ringmaster < Formula
  # audience: agent
  # agent-when: Use when splitting work among several AI agents at once, handing a task to another agent CLI, or queueing tasks to run unattended.
  desc "Directs Codex, agy and Claude Code workers side by side in Rex panes"
  homepage "https://github.com/sunfmin/ringmaster"
  version "0.1.7"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/ringmaster-v0.1.7/ringmaster-0.1.7-macos-arm64.tar.gz"
    sha256 "0e47d0f9dbd80d2aca99cc32a23d7b6acffe0662b6bc0590cd41d59303fb8e7b"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.7/ringmaster-0.1.7-linux-arm64.tar.gz"
      sha256 "5bb2881236cb56e091b495d1ea71059147cbc3261216a816540542d009a881ae"
    end
    on_intel do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.7/ringmaster-0.1.7-linux-x86_64.tar.gz"
      sha256 "041944b6b35df83bc210677512ac844327ba49846d7a4b91540acf414425e435"
    end
  end

  def install
    bin.install "ringmaster"
  end

  test do
    assert_equal "ringmaster #{version}", shell_output("#{bin}/ringmaster --version").strip
  end
end
