class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.54/docfit-0.1.54-macos-universal.tar.gz"
  sha256 "187099381dab8aeb01908b2d59238e6ff9a8e8bfa8507616cc19d2217033423c"
  version "0.1.54"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
