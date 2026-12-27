class Ringmaster < Formula
  # audience: agent
  # agent-when: Use when splitting work among several AI agents at once, handing a task to another agent CLI, or queueing tasks to run unattended.
  desc "Directs Codex, agy and Claude Code workers side by side in Rex panes"
  homepage "https://github.com/sunfmin/ringmaster"
  version "0.1.6"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/ringmaster-v0.1.6/ringmaster-0.1.6-macos-arm64.tar.gz"
    sha256 "6f282ddc79c7bbeb39eeb81ddc712f92eaeead576b9ed194dc142cdd982e42db"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.6/ringmaster-0.1.6-linux-arm64.tar.gz"
      sha256 "431c4b584821d491dc6d6ce1624dc618a24a86c5a9d77750da404612eb1e13ac"
    end
    on_intel do
      url "https://github.com/sunfmin/ringmaster/releases/download/v0.1.6/ringmaster-0.1.6-linux-x86_64.tar.gz"
      sha256 "e6d90d4ea72a03dd924657ca17f85805d11be4cd47470877e435acb1c8e5df52"
    end
  end

  def install
    bin.install "ringmaster"
  end

  test do
    assert_equal "ringmaster #{version}", shell_output("#{bin}/ringmaster --version").strip
  end
end
