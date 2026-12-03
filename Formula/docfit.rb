class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.17/docfit-0.1.17-macos-universal.tar.gz"
  sha256 "847dff86cb17ee61832eff1b427a0bdfff291a42e67d0294d79aa7824f5528f3"
  version "0.1.17"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
