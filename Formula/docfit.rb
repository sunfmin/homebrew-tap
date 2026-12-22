class Docfit < Formula
  # audience: agent
  # agent-when: Use when a task writes or edits a repo's documents (an ADR, README, CLAUDE.md, AGENTS.md, GLOSSARY.md, a skill), before the first edit, to see what each may hold and how long it may be; or asks to shorten one, move its content to its one home or fix its broken pointers, run or fix `docfit check`, take a task from `docfit next`, register a document in `docfit.toml`, or set docfit up on a repo.
  desc "Keeps each of a repo's documents in its one home and within its size budget"
  homepage "https://github.com/sunfmin/docfit"
  version "0.1.144"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.144/docfit-0.1.144-macos-universal.tar.gz"
    sha256 "7a9d5518709e21df60ded507d3bf0f0480f348f55b8748b150f0daffcc85b134"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.144/docfit-0.1.144-linux-arm64.tar.gz"
      sha256 "bab3dc854f3f45bbd7bb56623549742dcfb3c155ed867b88f2fc2d270af6f5d6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.144/docfit-0.1.144-linux-x86_64.tar.gz"
      sha256 "ae93b018b348cdc533b79b7ce65348c4974bb89a7dd5c53e896409dc3936f825"
    end
  end

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
