class Docfit < Formula
  # audience: agent
  # agent-when: Use when a task writes or edits a repo's documents (an ADR, README, CLAUDE.md, AGENTS.md, GLOSSARY.md, a skill), before the first edit, to see what each may hold and how long it may be; or asks to shorten one, move its content to its one home or fix its broken pointers, run or fix `docfit check`, take a task from `docfit next`, register a document in `docfit.toml`, or set docfit up on a repo.
  desc "Keeps each of a repo's documents in its one home and within its size budget"
  homepage "https://github.com/sunfmin/docfit"
  version "0.1.148"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.148/docfit-0.1.148-macos-universal.tar.gz"
    sha256 "9173f27d1f623e442c1ec2025f2e65db159665db4cefb548930e215f8a3a78dd"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.148/docfit-0.1.148-linux-arm64.tar.gz"
      sha256 "31ae424e32ee8793ef63ebdd6dd7edd44831d86e117dd1ba7c20fddb2416cc0b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.148/docfit-0.1.148-linux-x86_64.tar.gz"
      sha256 "8c0aac5f211c462f633275ebe67b37d21f99a14685f0d990941cc115a0d93f8e"
    end
  end

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
