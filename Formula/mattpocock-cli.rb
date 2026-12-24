class MattpocockCli < Formula
  # audience: agent
  # agent-when: Use when the user names Matt Pocock (dictation may write "Matt Peacock") or one of his skills, or asks, in any language, to grill or interview them on a plan, a design or an issue before it is filed, turn a plan into a spec or tickets, review code or its architecture, refactor or deepen modules, write tests first (TDD), diagnose a bug, or triage issues: run `mattpocock-cli help upstream` first to pick the skill, then `mattpocock-cli help <skill>` for its steps and the commands that do them.
  desc "Runs Matt Pocock's skills as steps: design-tree grilling, tickets, reviews"
  homepage "https://github.com/sunfmin/mattpocock-cli"
  version "0.1.12"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/mattpocock-cli-v0.1.12/mattpocock-cli-0.1.12-macos-arm64.tar.gz"
    sha256 "c1ab1dc4222f69b8f55989fb9320876ce3fe7ffeab4f702f7c20ae1826557c56"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.12/mattpocock-cli-0.1.12-linux-arm64.tar.gz"
      sha256 "91193c08aeb5c96176e828353be4160044e9c8c3d445de0536dfd9b6cd996494"
    end
    on_intel do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.12/mattpocock-cli-0.1.12-linux-x86_64.tar.gz"
      sha256 "2b2c45b39e34e9c2f0aceebdaecdf9c575947083a21dc92c6cd02a1e3bd6dded"
    end
  end

  def install
    bin.install "mattpocock-cli"
  end

  test do
    assert_equal "mattpocock-cli #{version}", shell_output("#{bin}/mattpocock-cli --version").strip
  end
end
