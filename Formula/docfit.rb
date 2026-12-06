class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.65/docfit-0.1.65-macos-universal.tar.gz"
  sha256 "73f6e05211afbc69b18308146538729ad5f952001bf5f870fc0df0ec00baeb48"
  version "0.1.65"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
