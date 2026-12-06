class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.66/docfit-0.1.66-macos-universal.tar.gz"
  sha256 "3c957c73299997f7f196a73eaa5736999cd4108f452d956a2bb24a2e8a663fe6"
  version "0.1.66"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
