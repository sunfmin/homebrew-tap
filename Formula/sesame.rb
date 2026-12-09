class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.136/sesame-0.1.136-macos-universal.tar.gz"
  sha256 "74077fca2cceef64d5cf624daf76cae8adfe0641c156614482936ead6444b51c"
  version "0.1.136"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
