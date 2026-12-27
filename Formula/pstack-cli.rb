class PstackCli < Formula
  # audience: agent
  # agent-when: Use when asked what was decided or done before, to log decisions, compare benchmark runs, score evals or slop-check prose.
  desc "Runs pstack's skills as steps: transcript recall, decision logs, eval scoring"
  homepage "https://github.com/sunfmin/pstack-cli"
  version "0.1.19"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/pstack-cli-v0.1.19/pstack-cli-0.1.19-macos-arm64.tar.gz"
    sha256 "a3b5dd0dd29bb8c1cc61a5dc4e9b16f90633b0d24e0b3e42dc62b90fd05075d5"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/pstack-cli/releases/download/v0.1.19/pstack-cli-0.1.19-linux-arm64.tar.gz"
      sha256 "92c78b186680361fb07b7869166b864c4f9783384be7fc478dc4d63ed5d10613"
    end
    on_intel do
      url "https://github.com/sunfmin/pstack-cli/releases/download/v0.1.19/pstack-cli-0.1.19-linux-x86_64.tar.gz"
      sha256 "6c956b48073265b6e5ecdb06b8315a5b86e45da770fed2b86fc86756d50b6eb7"
    end
  end

  def install
    bin.install "pstack-cli"
  end

  test do
    assert_equal "pstack-cli #{version}", shell_output("#{bin}/pstack-cli --version").strip
  end
end
