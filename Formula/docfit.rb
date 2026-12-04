class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.28/docfit-0.1.28-macos-universal.tar.gz"
  sha256 "8774606cae0ebd5f11548aec3270a3f608d989181005e5174d6ada17769a5e05"
  version "0.1.28"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
