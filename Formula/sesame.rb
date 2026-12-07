class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.120/sesame-0.1.120-macos-universal.tar.gz"
  sha256 "71adf75352d505828eb7b470206a171da82adf0b3a6fa57b2358f07aa5110abc"
  version "0.1.120"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
