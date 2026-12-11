class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.143/sesame-0.1.143-macos-universal.tar.gz"
  sha256 "857d61ed9fee7b3defa7ddbb58bd62a1d5fad75bec1680dda3b43b52f6b3f896"
  version "0.1.143"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
