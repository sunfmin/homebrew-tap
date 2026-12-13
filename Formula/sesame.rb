class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.157/sesame-0.1.157-macos-universal.tar.gz"
  sha256 "39354867338961e1bdedd626bb6ee732bfff6c557bfb6cebdf436b760fb077d0"
  version "0.1.157"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
