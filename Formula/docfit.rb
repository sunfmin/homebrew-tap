class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.39/docfit-0.1.39-macos-universal.tar.gz"
  sha256 "b53b5d094ba74ff152b7020b02f29bd12468d36193622a618ab46850e4f10e05"
  version "0.1.39"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
