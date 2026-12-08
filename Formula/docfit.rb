class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.88/docfit-0.1.88-macos-universal.tar.gz"
  sha256 "8b253bbdbeae2bb9206ddb36833b8b91d91a222ca6495b6bcb935d5bb643727d"
  version "0.1.88"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
