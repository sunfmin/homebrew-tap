class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.77/sesame-0.1.77-macos-universal.tar.gz"
  sha256 "fbed684716aeb79b8fab1c29ffb4b70baf945cf8ff04a6cd36f9cb6241cbaee8"
  version "0.1.77"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
