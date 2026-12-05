class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.84/sesame-0.1.84-macos-universal.tar.gz"
  sha256 "57504c32e8f9883ebffdc285440f92f1a8803f5995443e3c7f4c5cc6280aeefd"
  version "0.1.84"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
