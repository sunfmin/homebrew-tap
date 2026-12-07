class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.114/sesame-0.1.114-macos-universal.tar.gz"
  sha256 "147d4d4afcc18f83fc0e71f9a2502ae6bd360cc4e529fa1824e250e04c80aaa2"
  version "0.1.114"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
