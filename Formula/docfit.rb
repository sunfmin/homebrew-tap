class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.80/docfit-0.1.80-macos-universal.tar.gz"
  sha256 "171b553dfd444b5186d4b364fde409717a2ae97b2176db1b17647349fe9318f0"
  version "0.1.80"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
