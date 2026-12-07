class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.118/sesame-0.1.118-macos-universal.tar.gz"
  sha256 "af7d728bd33206307aefb1baa6a6157a47c6c6e07e461bc8f6ea5901de3a2248"
  version "0.1.118"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
