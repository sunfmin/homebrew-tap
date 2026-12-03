class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.16/docfit-0.1.16-macos-universal.tar.gz"
  sha256 "94bb9662e830f06303c1a31d99d9d34a3a0608d0b1480c9ba09917169aeeb9d4"
  version "0.1.16"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
