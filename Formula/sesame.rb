class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.149/sesame-0.1.149-macos-universal.tar.gz"
  sha256 "02d41c6e4cca127ac99bff35630959c6dbf5d198110e94f0ff52c00e48649abc"
  version "0.1.149"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
