class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.106/docfit-0.1.106-macos-universal.tar.gz"
  sha256 "77a674505579dc1b342f9298e629452ab55923930da3c50d361cf878732a616d"
  version "0.1.106"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
