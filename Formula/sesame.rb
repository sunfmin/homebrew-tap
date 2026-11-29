class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.48/sesame-0.1.48-macos-universal.tar.gz"
  sha256 "b70b3717f3a61e3996cda2afcfc033263bf5580e2a57a4527347dd4312c3d5a2"
  version "0.1.48"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
