class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.84/docfit-0.1.84-macos-universal.tar.gz"
  sha256 "104db802ada851b7c5516ec759647fdaa0f74dd8549c660ab2eafac60329a3a7"
  version "0.1.84"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
