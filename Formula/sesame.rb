class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.92/sesame-0.1.92-macos-universal.tar.gz"
  sha256 "f3d51d889d76af613170276e85f24ddab627e26c8ea1cf73d0e0934da0f302f4"
  version "0.1.92"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
