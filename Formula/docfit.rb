class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.45/docfit-0.1.45-macos-universal.tar.gz"
  sha256 "180bbc62dcc256728d07750236aa8135715ba9a7d060f6cf3efd7b12e5e94f13"
  version "0.1.45"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
