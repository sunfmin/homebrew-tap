class Docfit < Formula
  # audience: agent
  # agent-when: Use when a task writes or edits a repo's documents (an ADR, README, CLAUDE.md, AGENTS.md, GLOSSARY.md, a skill), before the first edit, to see what each may hold and how long it may be; or asks to shorten one, move its content to its one home or fix its broken pointers, run or fix `docfit check`, take a task from `docfit next`, register a document in `docfit.toml`, or set docfit up on a repo.
  desc "Keeps each of a repo's documents in its one home and within its size budget"
  homepage "https://github.com/sunfmin/docfit"
  version "0.1.145"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.145/docfit-0.1.145-macos-universal.tar.gz"
    sha256 "5173e7b596540bd9ee88132cd9d41e59350f1fa514ad7f4e74dc787891a84456"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.145/docfit-0.1.145-linux-arm64.tar.gz"
      sha256 "297a9863569363371f7fd5538f89cbfcdceeb763ec04f4a75c0048f223be3ff1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.145/docfit-0.1.145-linux-x86_64.tar.gz"
      sha256 "6f6900b1d3d79e78ac14dc0b9d636dd6e7f600f997fde2b1399d0b8d621f61ea"
    end
  end

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
