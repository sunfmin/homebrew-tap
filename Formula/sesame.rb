class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.85/sesame-0.1.85-macos-universal.tar.gz"
  sha256 "4eb7b5914f513d7f3c1bfd19c7eca243e4c21a08a11d6da75e8995cce61ccee7"
  version "0.1.85"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
