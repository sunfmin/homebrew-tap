class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.65/sesame-0.1.65-macos-universal.tar.gz"
  sha256 "e3b130c37fdee9554cef63694a70c5f5a61d26394ff62e5059d56ec88dfc94db"
  version "0.1.65"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
