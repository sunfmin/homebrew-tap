class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.109/sesame-0.1.109-macos-universal.tar.gz"
  sha256 "dba6e94e122c60799f7c234d0c52983b4cf7e0f2b9f79fe1d52985c7e1a2efc6"
  version "0.1.109"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
