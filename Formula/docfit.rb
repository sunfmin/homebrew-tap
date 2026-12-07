class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.75/docfit-0.1.75-macos-universal.tar.gz"
  sha256 "66765cf2aa53ba71edfadb4650c9fa56b06a9d9c99b56eeee0fb15751c4b1e9a"
  version "0.1.75"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
