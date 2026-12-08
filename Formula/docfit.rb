class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.94/docfit-0.1.94-macos-universal.tar.gz"
  sha256 "df7bd45e541634ae3b19b36f7a3c7f2b7f6c0dfe5f4aee584312708629e4bd96"
  version "0.1.94"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
