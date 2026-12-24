class PstackCli < Formula
  # audience: agent
  # agent-when: Use when the user asks what was decided or done before ("what did we decide about X", "where did we leave off", "show your work"), to log or audit decisions, to compare benchmark runs or check a host is quiet enough to measure, to blind or score evals, to measure or review a branch's change, to slop-check prose, to diff traces or screenshots, or names a pstack skill (recall, show-me-your-work, benchmark-checklist, poteto-mode, arena, swarm, the principle-* skills); run `pstack-cli --help` first, then `pstack-cli help <skill>` for the skill it names.
  desc "Runs pstack's skills as steps: transcript recall, decision logs, eval scoring"
  homepage "https://github.com/sunfmin/pstack-cli"
  version "0.1.15"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/pstack-cli-v0.1.15/pstack-cli-0.1.15-macos-arm64.tar.gz"
    sha256 "dcd4a67bafb10c57bc37969bd8f8233d87256ae6be1bd490681e3bc71f639bad"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/pstack-cli/releases/download/v0.1.15/pstack-cli-0.1.15-linux-arm64.tar.gz"
      sha256 "1659cebc7e58f8c8be61905395d8dc8b61f8e4650be1ab40d826ac74d9836b97"
    end
    on_intel do
      url "https://github.com/sunfmin/pstack-cli/releases/download/v0.1.15/pstack-cli-0.1.15-linux-x86_64.tar.gz"
      sha256 "c896187f80ba76e32c1d9071b9fb4714e3372445b88fda904b9a02c5ca8b24ad"
    end
  end

  def install
    bin.install "pstack-cli"
  end

  test do
    assert_equal "pstack-cli #{version}", shell_output("#{bin}/pstack-cli --version").strip
  end
end
