class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.122/sesame-0.1.122-macos-universal.tar.gz"
  sha256 "aa40f974a01df5dcb80b4e06be51497e7409befaf30254cb143f7a758b817d42"
  version "0.1.122"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
