class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.112/docfit-0.1.112-macos-universal.tar.gz"
  sha256 "1e5d411b1f012b9752557fda6734a6ba47728a60f4855dd279f15f186c8e5021"
  version "0.1.112"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
