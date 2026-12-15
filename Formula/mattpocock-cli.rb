class MattpocockCli < Formula
  # audience: agent
  # agent-when: Use when the user names Matt Pocock (dictation may write "Matt Peacock") or one of his skills, or asks, in any language, to grill or interview them on a plan, a design or an issue before it is filed, turn a plan into a spec or tickets, review code or its architecture, refactor or deepen modules, write tests first (TDD), diagnose a bug, or triage issues: run `mattpocock-cli help upstream` first to pick the skill, then `mattpocock-cli help <skill>` for its steps and the commands that do them.
  desc "Runs Matt Pocock's skills as steps: design-tree grilling, tickets, reviews"
  homepage "https://github.com/sunfmin/mattpocock-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/mattpocock-cli-v0.1.7/mattpocock-cli-0.1.7-macos-arm64.tar.gz"
  sha256 "31d04383043989b226d484929b5ce19a4d98682d95ea29d9b165e92ca7b62692"
  version "0.1.7"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "mattpocock-cli"
  end

  test do
    assert_equal "mattpocock-cli #{version}", shell_output("#{bin}/mattpocock-cli --version").strip
  end
end
