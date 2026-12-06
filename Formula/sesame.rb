class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.97/sesame-0.1.97-macos-universal.tar.gz"
  sha256 "a488aaa66ec4f0dc8a08f361e8223cc93f432d23ae7f2003eaee2530f28b82a9"
  version "0.1.97"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
