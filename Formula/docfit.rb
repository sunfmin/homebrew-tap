class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.62/docfit-0.1.62-macos-universal.tar.gz"
  sha256 "0aad5e31892a3fab35f90537815afc3a596a818eceb8fb52b5dc4ca8b850a8f2"
  version "0.1.62"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
