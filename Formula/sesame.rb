class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.128/sesame-0.1.128-macos-universal.tar.gz"
  sha256 "dd6f1d70829d12436998670491b21dda6e29ad2affd09dac30471e2063988397"
  version "0.1.128"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
