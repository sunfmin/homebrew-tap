class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.79/sesame-0.1.79-macos-universal.tar.gz"
  sha256 "3b8805f8eec41ad64ab59f508b96250217d1f94e0e357fcb25da97135cf7df31"
  version "0.1.79"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
