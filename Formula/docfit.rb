class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.19/docfit-0.1.19-macos-universal.tar.gz"
  sha256 "4fcc108d57f5ef0c208acbbb2c92e7cb0ce84407260fc3dd6be8b0dab2a28f92"
  version "0.1.19"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
