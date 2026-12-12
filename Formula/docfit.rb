class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.113/docfit-0.1.113-macos-universal.tar.gz"
  sha256 "b40b96aed2f560cf749f148e64b310e225e060693d1fd1709afa1fd35bce8f5c"
  version "0.1.113"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
