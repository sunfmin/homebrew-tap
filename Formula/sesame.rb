class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.90/sesame-0.1.90-macos-universal.tar.gz"
  sha256 "5c7395f50088f4179964dcedb5ed2174ed2fc06d0c83db69db87610f9a68ff5c"
  version "0.1.90"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
