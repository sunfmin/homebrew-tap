class MattpocockCli < Formula
  # audience: agent
  # agent-when: Use when the user names Matt Pocock (dictation may write "Matt Peacock") or one of his skills, or asks, in any language, to grill or interview them on a plan, a design or an issue before it is filed, turn a plan into a spec or tickets, review code or its architecture, refactor or deepen modules, write tests first (TDD), diagnose a bug, or triage issues: run `mattpocock-cli help upstream` first to pick the skill, then `mattpocock-cli help <skill>` for its steps and the commands that do them.
  desc "Runs Matt Pocock's skills as steps: design-tree grilling, tickets, reviews"
  homepage "https://github.com/sunfmin/mattpocock-cli"
  version "0.1.14"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/mattpocock-cli-v0.1.14/mattpocock-cli-0.1.14-macos-arm64.tar.gz"
    sha256 "fe628b490c7b1ed567aaa81cae82a9aa389f3e26d151c2fa10062940f073027c"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.14/mattpocock-cli-0.1.14-linux-arm64.tar.gz"
      sha256 "b8d1e08f59251d389d9d1a853492d5e05bcbaf2fad90d3538b08eb8686c69715"
    end
    on_intel do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.14/mattpocock-cli-0.1.14-linux-x86_64.tar.gz"
      sha256 "279d4818e07f62de7d0a7b4a50868650a5cc494a72e0ed1f91d88ed8fe695872"
    end
  end

  def install
    bin.install "mattpocock-cli"
  end

  test do
    assert_equal "mattpocock-cli #{version}", shell_output("#{bin}/mattpocock-cli --version").strip
  end
end
