class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.70/sesame-0.1.70-macos-universal.tar.gz"
  sha256 "a376f39c6ac20ed885b8eee93b830089486f51473bc5b5bd6a8d78d1a69d20dc"
  version "0.1.70"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
