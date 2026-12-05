class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.41/docfit-0.1.41-macos-universal.tar.gz"
  sha256 "18581a889ed9aad48e5f91eaff7616648ff8a31b2853ef4afe892e7219f4524c"
  version "0.1.41"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
