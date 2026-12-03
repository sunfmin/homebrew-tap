class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.67/sesame-0.1.67-macos-universal.tar.gz"
  sha256 "c08286dd54cfd7a476286fe75b64763ec40544fe6393286870240d6230d8e2b1"
  version "0.1.67"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
