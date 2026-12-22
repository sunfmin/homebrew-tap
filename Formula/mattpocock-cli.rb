class MattpocockCli < Formula
  # audience: agent
  # agent-when: Use when the user names Matt Pocock (dictation may write "Matt Peacock") or one of his skills, or asks, in any language, to grill or interview them on a plan, a design or an issue before it is filed, turn a plan into a spec or tickets, review code or its architecture, refactor or deepen modules, write tests first (TDD), diagnose a bug, or triage issues: run `mattpocock-cli help upstream` first to pick the skill, then `mattpocock-cli help <skill>` for its steps and the commands that do them.
  desc "Runs Matt Pocock's skills as steps: design-tree grilling, tickets, reviews"
  homepage "https://github.com/sunfmin/mattpocock-cli"
  version "0.1.11"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/mattpocock-cli-v0.1.11/mattpocock-cli-0.1.11-macos-arm64.tar.gz"
    sha256 "355e9830fbbf49830b61749e4717f31181e73b6fb49b1b3b01ae9358619ff929"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.11/mattpocock-cli-0.1.11-linux-arm64.tar.gz"
      sha256 "a576d71766873edb5e84d093f62ca54965451d505f08b69f29daac9ed909f3e1"
    end
    on_intel do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.11/mattpocock-cli-0.1.11-linux-x86_64.tar.gz"
      sha256 "0093c18d2bd61d8ebbeac59f3e126247998c7ad1b1dcd7ed26622fce7f043429"
    end
  end

  def install
    bin.install "mattpocock-cli"
  end

  test do
    assert_equal "mattpocock-cli #{version}", shell_output("#{bin}/mattpocock-cli --version").strip
  end
end
