class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.104/sesame-0.1.104-macos-universal.tar.gz"
  sha256 "68ba610a1784b05b63d9eb8c5c6b1f5a1081e271a255f81a3828a8f088009b8e"
  version "0.1.104"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
