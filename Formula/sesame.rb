class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.76/sesame-0.1.76-macos-universal.tar.gz"
  sha256 "45ea29fdc039c220340964fcb985bc03744ff9fd21c6ce02cd705631ea826c88"
  version "0.1.76"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
