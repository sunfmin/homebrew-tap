class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.108/sesame-0.1.108-macos-universal.tar.gz"
  sha256 "b3a4deb9b95fd806051bb3ae9ba98579c7e438865c1dac022614ff915b368a44"
  version "0.1.108"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
