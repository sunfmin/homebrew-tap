class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.124/sesame-0.1.124-macos-universal.tar.gz"
  sha256 "bf6786a8296930bf8d5fb1dd355a9a2db294fe131c82aef8eb8e3acca03adc53"
  version "0.1.124"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
