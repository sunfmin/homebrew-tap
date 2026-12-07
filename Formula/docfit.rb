class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.79/docfit-0.1.79-macos-universal.tar.gz"
  sha256 "37215e01a13d08398ef74b46ba14eaa5561ea1fecf03a53b0d314aeca2323322"
  version "0.1.79"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
