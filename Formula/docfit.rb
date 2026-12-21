class Docfit < Formula
  # audience: agent
  # agent-when: Use when a task writes or edits a repo's documents (an ADR, README, CLAUDE.md, AGENTS.md, GLOSSARY.md, a skill), before the first edit, to see what each may hold and how long it may be; or asks to shorten one, move its content to its one home or fix its broken pointers, run or fix `docfit check`, take a task from `docfit next`, register a document in `docfit.toml`, or set docfit up on a repo.
  desc "Keeps each of a repo's documents in its one home and within its size budget"
  homepage "https://github.com/sunfmin/docfit"
  version "0.1.142"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.142/docfit-0.1.142-macos-universal.tar.gz"
    sha256 "5ccd72a91ea51b775d855bdd1993e27de55f6c9860d9c2f63f6977314056530a"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.142/docfit-0.1.142-linux-arm64.tar.gz"
      sha256 "dab7b080aaa3bc96b392c41b5b4cbd1dede6f73d67c6a8cd1c9bd8630e97ef54"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.142/docfit-0.1.142-linux-x86_64.tar.gz"
      sha256 "84af2fd1cb8b42c580fa675fa568330b67b4c48959e3fab4b300ed0180f4a7d2"
    end
  end

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
