class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.125/sesame-0.1.125-macos-universal.tar.gz"
  sha256 "f6ae78017d7776e2eb61f0ab84eda0212750b7fafb88a67b8d7d51de93219a1b"
  version "0.1.125"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
