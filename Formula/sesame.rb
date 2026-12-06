class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.103/sesame-0.1.103-macos-universal.tar.gz"
  sha256 "c0f836cc7de154402cbf64f17898e4ac2f304e0892dd6d78dce69169a1c6e8ac"
  version "0.1.103"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
