class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.135/sesame-0.1.135-macos-universal.tar.gz"
  sha256 "71d2ab8ef4b3ec4cc4f457ec1a669ef6d5dfc9b88bd35fce459f198f9a0d1281"
  version "0.1.135"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
