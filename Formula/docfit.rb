class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.83/docfit-0.1.83-macos-universal.tar.gz"
  sha256 "66c3281db0131644357e6c9c7a16253056420f58c2b4a1ea5d300eb026a71697"
  version "0.1.83"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
