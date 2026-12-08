class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.130/sesame-0.1.130-macos-universal.tar.gz"
  sha256 "26c0a296edfddfe9b1277d1c9b31972c288dd8bc44042c51257983e50ff01c3f"
  version "0.1.130"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
