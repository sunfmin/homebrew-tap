# audience: agent
class Docfit < Formula
  desc "Keeps each of a repo's documents in its one home and within its size budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.116/docfit-0.1.116-macos-universal.tar.gz"
  sha256 "8d6bb6d46da18c85ebdf44430fbf1c984d328afb7efea040ad83877c3a29ef9a"
  version "0.1.116"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
