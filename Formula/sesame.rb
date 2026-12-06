class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.94/sesame-0.1.94-macos-universal.tar.gz"
  sha256 "74fe90990ecffb71e54f736d1ba38c5d1c9f1533787341a0f513d0eb09414889"
  version "0.1.94"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
