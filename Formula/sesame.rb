class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.88/sesame-0.1.88-macos-universal.tar.gz"
  sha256 "692e2f927c546a257deea8fce9074e62026f7a1f7c9c249da35a230aaea20348"
  version "0.1.88"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
