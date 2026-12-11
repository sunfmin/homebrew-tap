class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.145/sesame-0.1.145-macos-universal.tar.gz"
  sha256 "3bff2935d93f8399b4557619e2f1f46aa4917cb85de807479ff1a607ec371f6e"
  version "0.1.145"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
