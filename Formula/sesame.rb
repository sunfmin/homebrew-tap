class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.72/sesame-0.1.72-macos-universal.tar.gz"
  sha256 "5de8d6f0f33f231cd900ee6684d559dff6559e2f3723f8d2760378209acd23c6"
  version "0.1.72"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
