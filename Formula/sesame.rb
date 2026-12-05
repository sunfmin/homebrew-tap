class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.81/sesame-0.1.81-macos-universal.tar.gz"
  sha256 "69a2bce902a8b516ef999ce4b4a4474d0124dc56d7049a44dbeb7777fddf0a99"
  version "0.1.81"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
