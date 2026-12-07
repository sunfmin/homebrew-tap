class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.111/sesame-0.1.111-macos-universal.tar.gz"
  sha256 "66d41ca944b131e71c50cf4bde409e3ccdbce58e91c8c5244b9d3d68bc791a9d"
  version "0.1.111"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
