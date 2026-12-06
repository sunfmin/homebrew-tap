class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.51/docfit-0.1.51-macos-universal.tar.gz"
  sha256 "e5b7ccfa1d77ff83f46c784d08ed75f4ee96a5e11a814faf3967f8bf1fe64fa9"
  version "0.1.51"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
