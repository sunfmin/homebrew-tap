class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.86/sesame-0.1.86-macos-universal.tar.gz"
  sha256 "4e27d0214c3444385263ada34e4874836f1d7a345f8379a7eced9bd4fca3ba82"
  version "0.1.86"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
