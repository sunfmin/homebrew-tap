class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.100/docfit-0.1.100-macos-universal.tar.gz"
  sha256 "f32cd92c9c9ce3bc82e349b33e2d03302deabb26fea45cf6befd039c416a8114"
  version "0.1.100"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
