class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.64/docfit-0.1.64-macos-universal.tar.gz"
  sha256 "2d8003adbb6961d9c0e05cbbe89d543bcd496d42eeb547cf324504fb91bd6a26"
  version "0.1.64"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
