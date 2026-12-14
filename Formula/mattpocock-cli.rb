class MattpocockCli < Formula
  # audience: agent
  # agent-when: Use when the user asks, in any language, to grill or interview them on a plan or design, turn a plan into a spec or tickets, review code or its architecture, refactor or deepen modules, write tests first (TDD), diagnose a bug, or triage issues: run `mattpocock-cli help upstream` first to pick the skill, then `mattpocock-cli help <skill>` for its steps and the commands that do them.
  desc "Runs Matt Pocock's skills as steps: design-tree grilling, tickets, reviews"
  homepage "https://github.com/sunfmin/mattpocock-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/mattpocock-cli-v0.1.5/mattpocock-cli-0.1.5-macos-arm64.tar.gz"
  sha256 "354cc0018271421831041f95b4c9b9d4f0438831dcee1dbbac1c479bb987a20a"
  version "0.1.5"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "mattpocock-cli"
  end

  test do
    assert_equal "mattpocock-cli #{version}", shell_output("#{bin}/mattpocock-cli --version").strip
  end
end
