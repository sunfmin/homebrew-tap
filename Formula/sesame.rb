class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.134/sesame-0.1.134-macos-universal.tar.gz"
  sha256 "ffb57066fd43da57d372b2f89823d18fa32b3e830f66ab647b16679e6ce8bd21"
  version "0.1.134"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
