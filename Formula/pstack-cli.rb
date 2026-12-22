class PstackCli < Formula
  # audience: agent
  # agent-when: Use when the user asks what was decided or done before ("what did we decide about X", "where did we leave off", "show your work"), to log or audit decisions, to compare benchmark runs or check a host is quiet enough to measure, to blind or score evals, to measure or review a branch's change, to slop-check prose, to diff traces or screenshots, or names a pstack skill (recall, show-me-your-work, benchmark-checklist, poteto-mode, arena, swarm, the principle-* skills); run `pstack-cli --help` first, then `pstack-cli help <skill>` for the skill it names.
  desc "Runs pstack's skills as steps: transcript recall, decision logs, eval scoring"
  homepage "https://github.com/sunfmin/pstack-cli"
  version "0.1.13"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/pstack-cli-v0.1.13/pstack-cli-0.1.13-macos-arm64.tar.gz"
    sha256 "e3372a2cadb0eeddc2070bf0041d0023279d7b5c7333a8ce2a4a7bd84e8cc41f"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/pstack-cli/releases/download/v0.1.13/pstack-cli-0.1.13-linux-arm64.tar.gz"
      sha256 "8a8a5b4b0f3ef1bc01601e2b6baa083ecb1c132d010e27bda82e259125c14342"
    end
    on_intel do
      url "https://github.com/sunfmin/pstack-cli/releases/download/v0.1.13/pstack-cli-0.1.13-linux-x86_64.tar.gz"
      sha256 "5639af082063e597e2cddda8034255bb716ef66833f70d3a71bbcb8f6d83bd39"
    end
  end

  def install
    bin.install "pstack-cli"
  end

  test do
    assert_equal "pstack-cli #{version}", shell_output("#{bin}/pstack-cli --version").strip
  end
end
