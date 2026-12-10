class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.141/sesame-0.1.141-macos-universal.tar.gz"
  sha256 "e0f40d9c0bb0682a56dd0165b5ebfd8355e3cfbcb17e53577f81497e2ace0dc0"
  version "0.1.141"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
