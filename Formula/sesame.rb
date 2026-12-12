class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.151/sesame-0.1.151-macos-universal.tar.gz"
  sha256 "a37b6b821d69b3a75b78d51113ce10b94c3fbe7fe49560b4dd6d87c7bfb98146"
  version "0.1.151"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
