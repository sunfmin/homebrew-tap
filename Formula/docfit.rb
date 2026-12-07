class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.69/docfit-0.1.69-macos-universal.tar.gz"
  sha256 "7f1b944c13dc652421d2d768c8312edd7dba3b58ff0423e56291e467f5f40854"
  version "0.1.69"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
