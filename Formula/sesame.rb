class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.51/sesame-0.1.51-macos-universal.tar.gz"
  sha256 "35fa1cc93ddf975f0042fdc1fa48cfaaeaee7d82f6b7dbf01ecc29b8e7d12767"
  version "0.1.51"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
