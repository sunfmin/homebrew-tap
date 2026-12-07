class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.72/docfit-0.1.72-macos-universal.tar.gz"
  sha256 "7d72ff06f32246f06082e0de685e6c1774efe08862bb76c22190d7e6b20654e8"
  version "0.1.72"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
