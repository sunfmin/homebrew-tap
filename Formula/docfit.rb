class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.71/docfit-0.1.71-macos-universal.tar.gz"
  sha256 "4a6d6bd831965974488b4e9dba24c09e7ae1211b0f56d4b62fc1b38bc9d5ad4a"
  version "0.1.71"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
