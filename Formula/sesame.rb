class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.132/sesame-0.1.132-macos-universal.tar.gz"
  sha256 "8fc87406fe86fd2cb63dffe78dbf2335ae05572cd7d375de0296ba5386deb2f9"
  version "0.1.132"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
