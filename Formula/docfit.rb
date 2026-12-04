class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.30/docfit-0.1.30-macos-universal.tar.gz"
  sha256 "73f49ebe32da9c58047e6b3f7e5c58227ed72dd7659c6e9660aa6f4ddd92b818"
  version "0.1.30"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
