class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.73/sesame-0.1.73-macos-universal.tar.gz"
  sha256 "804d624b2171f280571dea0b7c9e06d49d86b4c0e7898c87c12a31f521ec1f5c"
  version "0.1.73"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
