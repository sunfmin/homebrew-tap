class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.78/sesame-0.1.78-macos-universal.tar.gz"
  sha256 "9b291a1a1bf7013e0cf5c7b59f09179e4596ddd052b153a677c5ca8473298610"
  version "0.1.78"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
