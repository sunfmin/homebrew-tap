class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.37/docfit-0.1.37-macos-universal.tar.gz"
  sha256 "35feec3ed7ac2b037950c5d62b5b05c457b546e4a6d380f1e9138808f32cad28"
  version "0.1.37"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
