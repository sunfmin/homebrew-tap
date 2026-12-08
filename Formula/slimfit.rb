class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.150/slimfit-0.1.150-macos-universal.tar.gz"
  sha256 "51b320f1a00fe96080ef1858fecbbadcc8a10fe5af479575ea6d1083648a0f35"
  version "0.1.150"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
