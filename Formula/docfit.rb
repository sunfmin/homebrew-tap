class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.70/docfit-0.1.70-macos-universal.tar.gz"
  sha256 "b75f230bccc37a98c2a91d32d6aee10a3dc24a604821bc6a43f429fa30507a37"
  version "0.1.70"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
