class PstackCli < Formula
  # audience: agent
  # agent-when: Use when the user asks what was decided or done before ("what did we decide about X", "where did we leave off", "show your work"), to log or audit decisions, to compare benchmark runs or check a host is quiet enough to measure, to blind or score evals, to measure or review a branch's change, to slop-check prose, to diff traces or screenshots, or names a pstack skill (recall, show-me-your-work, benchmark-checklist, poteto-mode, arena, swarm, the principle-* skills); run `pstack-cli --help` first, then `pstack-cli help <skill>` for the skill it names.
  desc "Runs pstack's skills as steps: transcript recall, decision logs, eval scoring"
  homepage "https://github.com/sunfmin/pstack-cli"
  version "0.1.14"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/pstack-cli-v0.1.14/pstack-cli-0.1.14-macos-arm64.tar.gz"
    sha256 "5089766ce43fd9090bd72638223e87022b23fd7edef31566004bdefd24faa180"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/pstack-cli/releases/download/v0.1.14/pstack-cli-0.1.14-linux-arm64.tar.gz"
      sha256 "5734dc6f42e41b491b8122c67728e917c71416bf439190eaecf945e789eb07ce"
    end
    on_intel do
      url "https://github.com/sunfmin/pstack-cli/releases/download/v0.1.14/pstack-cli-0.1.14-linux-x86_64.tar.gz"
      sha256 "6069bc6e856510fed93801add8ac4b74e5663275f91ea19929f45450e76395aa"
    end
  end

  def install
    bin.install "pstack-cli"
  end

  test do
    assert_equal "pstack-cli #{version}", shell_output("#{bin}/pstack-cli --version").strip
  end
end
