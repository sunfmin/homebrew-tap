class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.107/sesame-0.1.107-macos-universal.tar.gz"
  sha256 "aefd4bfc4908ae1d293a0803ce394aba95642c4d78ea6796c06dbf482f4bc8be"
  version "0.1.107"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
