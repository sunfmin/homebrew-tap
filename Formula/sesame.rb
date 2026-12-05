class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.91/sesame-0.1.91-macos-universal.tar.gz"
  sha256 "b13045d9f98075dbcd40479e05095c6bd8656e5524a13dcdab7475d4ca01b9e2"
  version "0.1.91"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
