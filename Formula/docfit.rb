class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.67/docfit-0.1.67-macos-universal.tar.gz"
  sha256 "688377ab29c2c0596b95b86daa8389c909f1a942e6dd212e649193c01c286726"
  version "0.1.67"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
