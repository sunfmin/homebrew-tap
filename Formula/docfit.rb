class Docfit < Formula
  # audience: agent
  # agent-when: Use when a task writes or edits a repo's documents (an ADR, README, CLAUDE.md, AGENTS.md, GLOSSARY.md, a skill), before the first edit, to see what each may hold and how long it may be; or asks to shorten one, move its content to its one home or fix its broken pointers, run or fix `docfit check`, take a task from `docfit next`, register a document in `docfit.toml`, or set docfit up on a repo.
  desc "Keeps each of a repo's documents in its one home and within its size budget"
  homepage "https://github.com/sunfmin/docfit"
  version "0.1.143"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.143/docfit-0.1.143-macos-universal.tar.gz"
    sha256 "fb17c1f53d6857e794a1dafa09c3834b9949bae251edbceb3d8a37e3af33c8c2"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.143/docfit-0.1.143-linux-arm64.tar.gz"
      sha256 "84f685f93bf32f20e3af2e7d9dd199906cb59bded3c901083d926e7306fdc3df"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.143/docfit-0.1.143-linux-x86_64.tar.gz"
      sha256 "b71ae5e1fa1cc80abb42da47a24da5a86ff8309ac85dfc3c1476fc2f7b37719a"
    end
  end

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
