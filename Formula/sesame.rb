class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.83/sesame-0.1.83-macos-universal.tar.gz"
  sha256 "7d8b3cc111add93bd664dd84e8afa3e6418ad49970f13b98e6034956a0e84a2e"
  version "0.1.83"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
