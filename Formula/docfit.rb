class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.24/docfit-0.1.24-macos-universal.tar.gz"
  sha256 "e4280b700dbf1ad8536ebf8b18bba117995b81501ea2fcbf23fb328b3705f5ff"
  version "0.1.24"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
