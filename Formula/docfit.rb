class Docfit < Formula
  # audience: agent
  # agent-when: Use when writing or editing a repo's documents (README, CLAUDE.md, ADR, skill), before the first edit, or when `docfit check` fails.
  desc "Keeps each of a repo's documents in its one home and within its size budget"
  homepage "https://github.com/sunfmin/docfit"
  version "0.1.151"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.151/docfit-0.1.151-macos-universal.tar.gz"
    sha256 "6c3a29278e584438080482e3198d0259b084c56e557f611f17620e9697da8392"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.151/docfit-0.1.151-linux-arm64.tar.gz"
      sha256 "55afebd570a3ec940796c2bf92116ac3354381e5aa10341aecec57d1f9121d63"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.151/docfit-0.1.151-linux-x86_64.tar.gz"
      sha256 "a1e14e3773ee2f637b8e496dee5899aceb21814ab70fa67fc9af056944616f2f"
    end
  end

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
