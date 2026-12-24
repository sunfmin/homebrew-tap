class Docfit < Formula
  # audience: agent
  # agent-when: Use when a task writes or edits a repo's documents (an ADR, README, CLAUDE.md, AGENTS.md, GLOSSARY.md, a skill), before the first edit, to see what each may hold and how long it may be; or asks to shorten one, move its content to its one home or fix its broken pointers, run or fix `docfit check`, take a task from `docfit next`, register a document in `docfit.toml`, or set docfit up on a repo.
  desc "Keeps each of a repo's documents in its one home and within its size budget"
  homepage "https://github.com/sunfmin/docfit"
  version "0.1.146"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.146/docfit-0.1.146-macos-universal.tar.gz"
    sha256 "fa98171b9e91302396c853d54ec7d6bf6f1f91c7ca39ddfc420a8a7e59c75239"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.146/docfit-0.1.146-linux-arm64.tar.gz"
      sha256 "fef97c11750f6fbc8ed6f006af55c2095a159ee38110cdc64dad01f4a9d159e0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.146/docfit-0.1.146-linux-x86_64.tar.gz"
      sha256 "6a3e721a94f7c59714acecdfa96d40c81cfbc337c91578e4c90ba56682a17ddc"
    end
  end

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
