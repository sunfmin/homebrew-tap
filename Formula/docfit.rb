class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.33/docfit-0.1.33-macos-universal.tar.gz"
  sha256 "10b44e36d0fb63ec3c7d54d02664bc6d5a61df925d5521f214f668261ac7d659"
  version "0.1.33"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
