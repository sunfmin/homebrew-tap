class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.100/sesame-0.1.100-macos-universal.tar.gz"
  sha256 "dcd4fdc158fcd1c2c546aee9025206cc409459903179335c1b24ff0a417a633f"
  version "0.1.100"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
