class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.138/sesame-0.1.138-macos-universal.tar.gz"
  sha256 "b5f679ce28091c9681657abb3590a215ee64117154b8b5255d9de5ab24e48aff"
  version "0.1.138"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
