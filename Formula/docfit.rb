class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.104/docfit-0.1.104-macos-universal.tar.gz"
  sha256 "fd9492a83e2ee0bca53a9affefd60a64b0b307c04dfe96886668083a6148ee65"
  version "0.1.104"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
