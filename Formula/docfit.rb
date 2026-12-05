class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.38/docfit-0.1.38-macos-universal.tar.gz"
  sha256 "b63a216f3c904f9e8993c0d41e5b98f7eed03e9b4800b485676df5beb0322f6e"
  version "0.1.38"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
