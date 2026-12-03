class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.20/docfit-0.1.20-macos-universal.tar.gz"
  sha256 "6ad544bd224314ca7f1806eb3d97e2f6aac51cfd9cc3c81b6e2afd38d390659e"
  version "0.1.20"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
