class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.105/docfit-0.1.105-macos-universal.tar.gz"
  sha256 "77a7cb2236ba111828e0706a4ae967fa10bf4fb7826049377ab494ccdebf36b8"
  version "0.1.105"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
