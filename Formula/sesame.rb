class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.87/sesame-0.1.87-macos-universal.tar.gz"
  sha256 "9e966c24febe4b2ea212d47169cf035b1965b460df085d9829cc2839ed1a75d2"
  version "0.1.87"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
