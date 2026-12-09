class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.95/docfit-0.1.95-macos-universal.tar.gz"
  sha256 "37f2a0d8f8ca4a2ce9a1911210d4cd19829ca1e4e72c480743a83be738d33bff"
  version "0.1.95"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
