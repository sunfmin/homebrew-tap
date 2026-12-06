class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.95/sesame-0.1.95-macos-universal.tar.gz"
  sha256 "385fbf0072df1391d4c19a663aefdcd7a06ffad614d3d06449864f57884f3f0e"
  version "0.1.95"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
