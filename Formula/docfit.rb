class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.36/docfit-0.1.36-macos-universal.tar.gz"
  sha256 "1e0b25c15502859da1d5963c5b8f00e118d214ae4a2d26a07122fb0deeac9026"
  version "0.1.36"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
