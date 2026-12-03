class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.17/docfit-0.1.17-macos-universal.tar.gz"
  sha256 "3d8c9ebd5b520c2046ae7fb30987afc1339ab9cdde8bc5731e5ac4bde3e55728"
  version "0.1.17"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
