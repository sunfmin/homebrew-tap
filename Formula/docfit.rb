class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.31/docfit-0.1.31-macos-universal.tar.gz"
  sha256 "6388616a0c37b81ef39824c2099198b75e8898bd6c2f54f757512b1eae7dd097"
  version "0.1.31"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
