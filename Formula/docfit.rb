class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.74/docfit-0.1.74-macos-universal.tar.gz"
  sha256 "e2d598f52cfc27083e02f4fda38b9ebd7484dd975d02731d8d4b8b05624629d6"
  version "0.1.74"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
