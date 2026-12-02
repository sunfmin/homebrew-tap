class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.60/sesame-0.1.60-macos-universal.tar.gz"
  sha256 "dabd6392d54016f7b6a8bc614db67eeb84cbbdc6a382aa72cac60c3fabeb3b15"
  version "0.1.60"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
