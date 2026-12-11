class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.148/sesame-0.1.148-macos-universal.tar.gz"
  sha256 "27e9a14b3626d05d23059f17ce61749ca7623dd392d0c6116d8bf653a42f0bb2"
  version "0.1.148"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
