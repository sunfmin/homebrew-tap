class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.111/docfit-0.1.111-macos-universal.tar.gz"
  sha256 "60ae043036afc2d44a65dbf2eb76c22fc3bb92e624b8ebc5bf50aab02c288c62"
  version "0.1.111"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
