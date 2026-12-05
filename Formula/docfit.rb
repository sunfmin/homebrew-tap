class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.48/docfit-0.1.48-macos-universal.tar.gz"
  sha256 "daac07e329d65c157ce9d3ac9bcd774445aad84da027213adec76f8ad05df610"
  version "0.1.48"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
