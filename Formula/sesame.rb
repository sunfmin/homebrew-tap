class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.52/sesame-0.1.52-macos-universal.tar.gz"
  sha256 "4ad40498ec6a44e6681f4e85679ade69dbed16ba4c52251ff3137e41d342cecc"
  version "0.1.52"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
