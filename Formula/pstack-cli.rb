class PstackCli < Formula
  # audience: agent
  # agent-when: Use when the user asks what was decided or done before ("what did we decide about X", "where did we leave off", "show your work"), to log or audit decisions, to compare benchmark runs or check a host is quiet enough to measure, to blind or score evals, to measure or review a branch's change, to slop-check prose, to diff traces or screenshots, or names a pstack skill (recall, show-me-your-work, benchmark-checklist, poteto-mode, arena, swarm, the principle-* skills); run `pstack-cli --help` first, then `pstack-cli help <skill>` for the skill it names.
  desc "Runs pstack's skills as steps: transcript recall, decision logs, eval scoring"
  homepage "https://github.com/sunfmin/pstack-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/pstack-cli-v0.1.9/pstack-cli-0.1.9-macos-arm64.tar.gz"
  sha256 "cfec190dc95cb249bc5b2ca519215f408143555f375c5363374bae3ee1a1c7c4"
  version "0.1.9"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "pstack-cli"
  end

  test do
    assert_equal "pstack-cli #{version}", shell_output("#{bin}/pstack-cli --version").strip
  end
end
