class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.96/docfit-0.1.96-macos-universal.tar.gz"
  sha256 "70924f67270cbb2f1e91fc0fbdbe0850a0690bca234c043cf2a5a2f8df281556"
  version "0.1.96"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
