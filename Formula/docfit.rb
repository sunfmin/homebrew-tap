class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.73/docfit-0.1.73-macos-universal.tar.gz"
  sha256 "aca6f2f3d6af21a3798624831fd31d26c30f8b8a071ff9b2476e869e1f0617e4"
  version "0.1.73"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
