class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.127/sesame-0.1.127-macos-universal.tar.gz"
  sha256 "7d124114b55ae77545dfbddb476ba9d7a16de17386b4334447b3c06f9314c49e"
  version "0.1.127"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
