class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.129/sesame-0.1.129-macos-universal.tar.gz"
  sha256 "1e899df99d676a2b6c78727e174a059f57b4aa35ea3e663b04c2fbc8e4e1b11c"
  version "0.1.129"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
