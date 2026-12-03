class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.64/sesame-0.1.64-macos-universal.tar.gz"
  sha256 "4fc888816d9dab1487ac0e2a02488801f331532014928d2a4d6f863f434156a1"
  version "0.1.64"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
