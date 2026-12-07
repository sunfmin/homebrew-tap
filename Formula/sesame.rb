class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.113/sesame-0.1.113-macos-universal.tar.gz"
  sha256 "0fc56b33d54fb48f3697671d8a7305c68fe0bde7d52e99a966f0c147cf020263"
  version "0.1.113"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
