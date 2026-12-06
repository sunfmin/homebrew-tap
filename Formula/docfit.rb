class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.57/docfit-0.1.57-macos-universal.tar.gz"
  sha256 "e268e29376fa77d7e1dd8563e91439c1b207675898bbd104f4194f37f1d01a42"
  version "0.1.57"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
