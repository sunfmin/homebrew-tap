class PstackCli < Formula
  # audience: agent
  # agent-when: Use when the user asks what was decided or done before ("what did we decide about X", "where did we leave off", "show your work"), to log or audit decisions, to compare benchmark runs or check a host is quiet enough to measure, to blind or score evals, to measure or review a branch's change, to slop-check prose, to diff traces or screenshots, or names a pstack skill (recall, show-me-your-work, benchmark-checklist, poteto-mode, arena, swarm, the principle-* skills); run `pstack-cli --help` first, then `pstack-cli help <skill>` for the skill it names.
  desc "Runs pstack's skills as steps: transcript recall, decision logs, eval scoring"
  homepage "https://github.com/sunfmin/pstack-cli"
  version "0.1.18"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/pstack-cli-v0.1.18/pstack-cli-0.1.18-macos-arm64.tar.gz"
    sha256 "24fb6b5bca6ee148054e85cea73e687524dd54002d2177783448be77e40e324b"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/pstack-cli/releases/download/v0.1.18/pstack-cli-0.1.18-linux-arm64.tar.gz"
      sha256 "ff0594c3872b8f2a0c8b65859dc45c282f285351badccba0652684d18196eb51"
    end
    on_intel do
      url "https://github.com/sunfmin/pstack-cli/releases/download/v0.1.18/pstack-cli-0.1.18-linux-x86_64.tar.gz"
      sha256 "cfc240e0a7a588bb7611c3a2d182b034a486586e490c452273947248f38cfc5f"
    end
  end

  def install
    bin.install "pstack-cli"
  end

  test do
    assert_equal "pstack-cli #{version}", shell_output("#{bin}/pstack-cli --version").strip
  end
end
