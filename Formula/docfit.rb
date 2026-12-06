class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.52/docfit-0.1.52-macos-universal.tar.gz"
  sha256 "627a1e4ec92221b78940ec4dab48d39866e1edcf01d488ba7e1b62c5b63138a6"
  version "0.1.52"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
