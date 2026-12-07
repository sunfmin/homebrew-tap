class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.117/sesame-0.1.117-macos-universal.tar.gz"
  sha256 "67c68d8b82cf61304220b03b6ce82c980d019b50c198982c474846b43bc00099"
  version "0.1.117"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
