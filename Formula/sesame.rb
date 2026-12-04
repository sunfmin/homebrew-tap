class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.74/sesame-0.1.74-macos-universal.tar.gz"
  sha256 "cc13ad0e05ab7798ae089aa7b5294abbb2b01702d6b3e6ec0946b423ece59b2e"
  version "0.1.74"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
