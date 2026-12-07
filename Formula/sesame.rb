class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.126/sesame-0.1.126-macos-universal.tar.gz"
  sha256 "5e62e6893f1de4406f40229eb775ba54bb2b9a900e369b92caf58eed65aecff8"
  version "0.1.126"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
