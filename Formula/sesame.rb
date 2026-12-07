class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.112/sesame-0.1.112-macos-universal.tar.gz"
  sha256 "69a286ba08afa61ca094bd8e9899c715c5f65a41db8b4136db5c6e7aaf933352"
  version "0.1.112"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
