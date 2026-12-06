class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.53/docfit-0.1.53-macos-universal.tar.gz"
  sha256 "75e1356cd1fcbf4d7326841cd82969b636625fb4fb79aac64ce944120b412498"
  version "0.1.53"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
