class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.89/sesame-0.1.89-macos-universal.tar.gz"
  sha256 "7a431d31fdf2464519c64fe1e5de55c37ca49a5e3710363bb0d578664fb8aec7"
  version "0.1.89"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
