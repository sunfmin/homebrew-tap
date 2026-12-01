class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.56/sesame-0.1.56-macos-universal.tar.gz"
  sha256 "9c87702827077f7b8df483bb57ef3bc7f2ed4ad8c83c87411238a07326b2eb31"
  version "0.1.56"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
