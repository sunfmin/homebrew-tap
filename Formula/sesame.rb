class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.153/sesame-0.1.153-macos-universal.tar.gz"
  sha256 "befb19685d4c494835a42bf585286a12c4a8f4076fc32fb15f3ffb6f575e8292"
  version "0.1.153"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
