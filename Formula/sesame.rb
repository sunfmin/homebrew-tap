class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.63/sesame-0.1.63-macos-universal.tar.gz"
  sha256 "f410a3840bce09091fe14f8b02fb01c30c00dd2c9de6f9392f4e545b7b194eed"
  version "0.1.63"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
