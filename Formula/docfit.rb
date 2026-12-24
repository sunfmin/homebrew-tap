class Docfit < Formula
  # audience: agent
  # agent-when: Use when a task writes or edits a repo's documents (an ADR, README, CLAUDE.md, AGENTS.md, GLOSSARY.md, a skill), before the first edit, to see what each may hold and how long it may be; or asks to shorten one, move its content to its one home or fix its broken pointers, run or fix `docfit check`, take a task from `docfit next`, register a document in `docfit.toml`, or set docfit up on a repo.
  desc "Keeps each of a repo's documents in its one home and within its size budget"
  homepage "https://github.com/sunfmin/docfit"
  version "0.1.147"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.147/docfit-0.1.147-macos-universal.tar.gz"
    sha256 "1a595faba7255813c0ebf8df585488643306c9bf29bee0db584728066556e99d"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.147/docfit-0.1.147-linux-arm64.tar.gz"
      sha256 "d78316e442fcbecb552e63a649f2a6a76e96ab13dffb36c43776647910f23b74"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.147/docfit-0.1.147-linux-x86_64.tar.gz"
      sha256 "8c33553c348f0dd4a28fb1da00bc8d2661e8a51c8ccfb449eff249b838e002c0"
    end
  end

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
