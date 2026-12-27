class Docfit < Formula
  # audience: agent
  # agent-when: Use when writing or editing a repo's documents (README, CLAUDE.md, ADR, skill), before the first edit, or when `docfit check` fails.
  desc "Keeps each of a repo's documents in its one home and within its size budget"
  homepage "https://github.com/sunfmin/docfit"
  version "0.1.150"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.150/docfit-0.1.150-macos-universal.tar.gz"
    sha256 "7c770dc68ae830f4a6ac374ee7be7780e744cc96f6920b2068cfe59964dcea0d"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.150/docfit-0.1.150-linux-arm64.tar.gz"
      sha256 "f1601f9c76d443786e80e8cd2f288a15d545bf304ad3ccd579d1826f40e60a2c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.150/docfit-0.1.150-linux-x86_64.tar.gz"
      sha256 "a5ec0fb2020ddc51c719b3a8705a368853b5e3efb0b9b9e286d19f1e90c46e1a"
    end
  end

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
