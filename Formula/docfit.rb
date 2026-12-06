class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.55/docfit-0.1.55-macos-universal.tar.gz"
  sha256 "4e09bcc2d09bda6602cb64da71b1248e80f0d4e1792d76c589af3e689fe424ea"
  version "0.1.55"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
