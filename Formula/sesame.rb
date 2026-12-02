class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.59/sesame-0.1.59-macos-universal.tar.gz"
  sha256 "dfbcce839f8211fbf269214edaf9a7b3d5925d141639c80f1dca1e4eb6e411e9"
  version "0.1.59"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
