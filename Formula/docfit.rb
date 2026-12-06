class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.51/docfit-0.1.51-macos-universal.tar.gz"
  sha256 "eef9b8278c4457330349a4b7d5e93999e7c16908d20f13fccca2cc139161a52d"
  version "0.1.51"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
