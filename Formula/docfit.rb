class Docfit < Formula
  # audience: agent
  # agent-when: Use when a task writes or edits a repo's documents (an ADR, README, CLAUDE.md, AGENTS.md, GLOSSARY.md, a skill), before the first edit, to see what each may hold and how long it may be; or asks to shorten one, move its content to its one home or fix its broken pointers, run or fix `docfit check`, take a task from `docfit next`, register a document in `docfit.toml`, or set docfit up on a repo.
  desc "Keeps each of a repo's documents in its one home and within its size budget"
  homepage "https://github.com/sunfmin/docfit"
  version "0.1.149"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.149/docfit-0.1.149-macos-universal.tar.gz"
    sha256 "53a0a1bbf850d57ab91e42b03a8c9cd7f5b0c47630346215e5363b8a778daf91"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.149/docfit-0.1.149-linux-arm64.tar.gz"
      sha256 "6344bd47e5045704a10252e2091ac9db5b25e329836aedef43ab62daf1919021"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.149/docfit-0.1.149-linux-x86_64.tar.gz"
      sha256 "2285709875cb10e598ea531902a5a2afc4236b3dbc644b921b911ef728d5373a"
    end
  end

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
