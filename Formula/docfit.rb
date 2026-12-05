class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.46/docfit-0.1.46-macos-universal.tar.gz"
  sha256 "795f6e57fdea8c76ddf912ab3af47d665140bf0d3fe6af623ef09e4daeefaf1e"
  version "0.1.46"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
