class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.89/docfit-0.1.89-macos-universal.tar.gz"
  sha256 "4a1bccfd57a6e4694c301672baa6b2fa21a400988c073a87bb41a23d5a2b6512"
  version "0.1.89"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
