class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.44/docfit-0.1.44-macos-universal.tar.gz"
  sha256 "264717a84df5f7bff456ad630517c351d1c993cc2a06799bebca0ee3cc130f1a"
  version "0.1.44"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
