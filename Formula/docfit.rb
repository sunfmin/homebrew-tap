class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.63/docfit-0.1.63-macos-universal.tar.gz"
  sha256 "4a6c3ae5302a7735fac45cc39a0279ae9951fab9d72ec0f490e8461ed3668d18"
  version "0.1.63"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
