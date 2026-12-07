class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.81/docfit-0.1.81-macos-universal.tar.gz"
  sha256 "935aa3f1b2e9f11f5006430b4d935aa04c7f83d5642f766abf3852a1d65be476"
  version "0.1.81"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
