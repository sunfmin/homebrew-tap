class Ringmaster < Formula
  # audience: agent
  # agent-when: Use when splitting work among several AI agents at once, handing a task to another agent CLI, or queueing tasks to run unattended.
  desc "Directs Codex, agy, Claude Code and Kimi Code workers side by side in Rex panes"
  homepage "https://github.com/sunfmin/ringmaster"
  version "0.1.9"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/ringmaster-v0.1.9/ringmaster-0.1.9-macos-arm64.tar.gz"
    sha256 "f13901a525f736833e3bc8a8573911ddc2e20780ffbb39c8bfff5692584bba6f"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.9/ringmaster-0.1.9-linux-arm64.tar.gz"
      sha256 "5a2573a23b66540a040ab724e56f3ef1eb0fcc476518314b9ce154bdf91d76f9"
    end
    on_intel do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.9/ringmaster-0.1.9-linux-x86_64.tar.gz"
      sha256 "81b353f19d87487d6cd280e0c1abeeff777e17846894332a0ed26dbd543e6914"
    end
  end

  def install
    bin.install "ringmaster"
  end

  test do
    assert_equal "ringmaster #{version}", shell_output("#{bin}/ringmaster --version").strip
  end
end
