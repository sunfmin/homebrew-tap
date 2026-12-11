class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.146/sesame-0.1.146-macos-universal.tar.gz"
  sha256 "3e9b3b413c0ae42cd828b3fcdd02d7571d09cbaa051f305bd9158d44108b423b"
  version "0.1.146"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
