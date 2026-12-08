class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.133/sesame-0.1.133-macos-universal.tar.gz"
  sha256 "288a87574f21f2a8c062b46fd640d931dba5b83a333cb7ed1d67a773cc4d974c"
  version "0.1.133"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
