class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.53/sesame-0.1.53-macos-universal.tar.gz"
  sha256 "2cbe749f880a6beaab2f74ca08e6db8ee5bb42d9784f0023328503838deebcc3"
  version "0.1.53"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
