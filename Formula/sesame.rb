class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.54/sesame-0.1.54-macos-universal.tar.gz"
  sha256 "be8c5f981f82a8783d6abef2652562d22e58c4e518d79b87b7f3e0c75a906b12"
  version "0.1.54"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
