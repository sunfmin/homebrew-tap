class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.70/docfit-0.1.70-macos-universal.tar.gz"
  sha256 "597217bdb74b67447a1175240ee97e963b7cde7ce19d0687d7cac8859bf9a184"
  version "0.1.70"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
