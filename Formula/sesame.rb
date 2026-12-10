class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.140/sesame-0.1.140-macos-universal.tar.gz"
  sha256 "35d1f6ad9f11e8a2832d6a298e7a00773597ca9680c1fc034d4f87e0cbe0d2de"
  version "0.1.140"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
