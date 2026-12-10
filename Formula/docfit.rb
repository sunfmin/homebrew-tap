class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.98/docfit-0.1.98-macos-universal.tar.gz"
  sha256 "0f1f1488a3bcf8ecbe67eaba5e3ca8399936dc182c82ef56124727529394bd92"
  version "0.1.98"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
