class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.98/sesame-0.1.98-macos-universal.tar.gz"
  sha256 "38b07c437b853b917fa9b86369f629ec20a7a4ecc8314cd1b76f61477e1ba385"
  version "0.1.98"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
