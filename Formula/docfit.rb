class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.82/docfit-0.1.82-macos-universal.tar.gz"
  sha256 "9353d4e28d1034a747b381b9264bc6c88e7a2c36b68635fb0d94969ab88a08d3"
  version "0.1.82"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
