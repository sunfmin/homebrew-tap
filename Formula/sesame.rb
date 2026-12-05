class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.80/sesame-0.1.80-macos-universal.tar.gz"
  sha256 "adbcbec8f179bc6f26f8d00d0b64350412355af68decdf7822e98a71a6569a51"
  version "0.1.80"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
