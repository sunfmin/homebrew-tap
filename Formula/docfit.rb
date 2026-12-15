class Docfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a repo's documents each in its one home and within its budget, i.e. to run or fix `docfit check`, register a document under a kind in `docfit.toml`, or set docfit up on a repo.
  desc "Keeps each of a repo's documents in its one home and within its size budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.123/docfit-0.1.123-macos-universal.tar.gz"
  sha256 "367fc35c2f7f2eb91b7ca0374f525ec651185380622dd605e15ce8552454e566"
  version "0.1.123"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
