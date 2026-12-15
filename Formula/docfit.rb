class Docfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a repo's documents each in its one home and within its budget, i.e. to run or fix `docfit check`, register a document under a kind in `docfit.toml`, or set docfit up on a repo.
  desc "Keeps each of a repo's documents in its one home and within its size budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.126/docfit-0.1.126-macos-universal.tar.gz"
  sha256 "1b9624c9b10b5ec412b8b4c33acc36d9b39ae146a7802cf143a59aa6153bba0a"
  version "0.1.126"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
