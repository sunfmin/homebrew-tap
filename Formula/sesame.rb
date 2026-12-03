class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.66/sesame-0.1.66-macos-universal.tar.gz"
  sha256 "d3f3fef880c395bb98671dd2b877a88ace578393d8056d6055bdd6d3a8cfa195"
  version "0.1.66"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
