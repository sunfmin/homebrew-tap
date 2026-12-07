class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.123/sesame-0.1.123-macos-universal.tar.gz"
  sha256 "549069d1b0afd6b15592b146d388d580615ef783b3b48234453b23d951431c8b"
  version "0.1.123"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
