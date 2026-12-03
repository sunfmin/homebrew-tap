class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.61/sesame-0.1.61-macos-universal.tar.gz"
  sha256 "4334ef558e9760d655450bd52bdb6281fe9e37bb0ac978be4ad21a8926481256"
  version "0.1.61"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
