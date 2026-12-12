class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.154/sesame-0.1.154-macos-universal.tar.gz"
  sha256 "2537a6ed796216d10617feb4c28880057fb8a9c16a6ad758396f604925f4b786"
  version "0.1.154"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
