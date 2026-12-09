class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.137/sesame-0.1.137-macos-universal.tar.gz"
  sha256 "b5b9248435057453ed411708ef2e0003c509cefa66c8fc3db7ffa9fb506b4bd4"
  version "0.1.137"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
