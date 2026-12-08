class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.87/docfit-0.1.87-macos-universal.tar.gz"
  sha256 "e36060c96794966f72a8abf52eeb6acf2b23c34d7f0b00f80af43e87d796ead8"
  version "0.1.87"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
