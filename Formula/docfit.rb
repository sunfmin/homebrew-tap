class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.110/docfit-0.1.110-macos-universal.tar.gz"
  sha256 "28d5cecfda66e1343d2193417901726201042b45fe8b66f3f122e7bcbeb1340c"
  version "0.1.110"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
