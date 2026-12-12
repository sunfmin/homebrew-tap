class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.155/sesame-0.1.155-macos-universal.tar.gz"
  sha256 "e5912cceee99b4a5ba5daf786dcd95fe15aa0b1cb61d57db4ece1042604d20cb"
  version "0.1.155"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
