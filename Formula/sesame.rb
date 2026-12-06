class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.96/sesame-0.1.96-macos-universal.tar.gz"
  sha256 "2b7d865bf979802f4a136347a20b0d58d8e15651816648e60077d9cd0ff96817"
  version "0.1.96"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
