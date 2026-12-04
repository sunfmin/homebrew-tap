class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.26/docfit-0.1.26-macos-universal.tar.gz"
  sha256 "e2428327c81aec2d3cb26ec6ede080a64902cca147800c83a1f90b7b12360273"
  version "0.1.26"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
