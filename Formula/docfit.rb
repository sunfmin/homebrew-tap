class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.108/docfit-0.1.108-macos-universal.tar.gz"
  sha256 "64e0c65b0842519ae01b57515893a690cdd31c1a51f32192bad90c5f3bf1ca86"
  version "0.1.108"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
