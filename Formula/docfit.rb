class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.103/docfit-0.1.103-macos-universal.tar.gz"
  sha256 "8ae8e38cd6c48ae911df3ad4c942aa2e9c181f85e399aec7ec24462ea969be82"
  version "0.1.103"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
