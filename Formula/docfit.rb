class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.40/docfit-0.1.40-macos-universal.tar.gz"
  sha256 "6dc246829ae77f5627a681cb1b0a9baa741b80305d0b38d0b3230ee9c131cbdf"
  version "0.1.40"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
