class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.121/sesame-0.1.121-macos-universal.tar.gz"
  sha256 "4225402b601b73810107d5a51ea696ecd0069d0e667ed65cdbb258d80a0e00f6"
  version "0.1.121"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
