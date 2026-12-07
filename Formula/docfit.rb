class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.77/docfit-0.1.77-macos-universal.tar.gz"
  sha256 "6ca2fd11d421d6c822c28d9068121888d73fcfffdf545f422a5ea77e8e83ec7d"
  version "0.1.77"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
