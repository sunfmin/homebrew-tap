class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.12/docfit-0.1.12-macos-universal.tar.gz"
  sha256 "14edf79fa98ae84242d1893d6ed083d3b9febdbf8b53a8875a6f6b4fe6f5f541"
  version "0.1.12"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
