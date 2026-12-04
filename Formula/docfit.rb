class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.29/docfit-0.1.29-macos-universal.tar.gz"
  sha256 "a24ad41b0373ab082765e33407098883e1520a5acc3524b800eb7f06117c4425"
  version "0.1.29"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
