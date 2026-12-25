class MattpocockCli < Formula
  # audience: agent
  # agent-when: Use when the user names Matt Pocock (dictation may write "Matt Peacock") or one of his skills, or asks, in any language, to grill or interview them on a plan, a design or an issue before it is filed, turn a plan into a spec or tickets, review code or its architecture, refactor or deepen modules, write tests first (TDD), diagnose a bug, or triage issues: run `mattpocock-cli help upstream` first to pick the skill, then `mattpocock-cli help <skill>` for its steps and the commands that do them.
  desc "Runs Matt Pocock's skills as steps: design-tree grilling, tickets, reviews"
  homepage "https://github.com/sunfmin/mattpocock-cli"
  version "0.1.13"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/mattpocock-cli-v0.1.13/mattpocock-cli-0.1.13-macos-arm64.tar.gz"
    sha256 "3035bc74011278f36450900638ef92d50d11a610e3ca9b43fffbc30c74a91421"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.13/mattpocock-cli-0.1.13-linux-arm64.tar.gz"
      sha256 "de12d88a5428ee0adb87e9127382034359e3e9c9382a6e1168380c4b6a3e66fd"
    end
    on_intel do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.13/mattpocock-cli-0.1.13-linux-x86_64.tar.gz"
      sha256 "91ef89303bb341a4b5130af4e378f25a73fda74daaf22057016aa07a1fb956b1"
    end
  end

  def install
    bin.install "mattpocock-cli"
  end

  test do
    assert_equal "mattpocock-cli #{version}", shell_output("#{bin}/mattpocock-cli --version").strip
  end
end
