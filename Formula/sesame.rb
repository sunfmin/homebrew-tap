class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.131/sesame-0.1.131-macos-universal.tar.gz"
  sha256 "7ffbc58e5a61461c248fca816cf74542f4951863c39dff3e4b8194c95f268eed"
  version "0.1.131"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
