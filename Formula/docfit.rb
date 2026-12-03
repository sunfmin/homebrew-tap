class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.23/docfit-0.1.23-macos-universal.tar.gz"
  sha256 "f6629170c960024db08f060a20dcb12145bab169b2768d139308965103c43539"
  version "0.1.23"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
