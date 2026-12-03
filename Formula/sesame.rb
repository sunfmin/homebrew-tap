class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.62/sesame-0.1.62-macos-universal.tar.gz"
  sha256 "1262416ab7c729e7e6087a0c3d9362011493ff9914f99169fff09a5df8c4f7df"
  version "0.1.62"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
