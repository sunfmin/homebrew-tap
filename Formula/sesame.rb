class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.93/sesame-0.1.93-macos-universal.tar.gz"
  sha256 "ad767a3027314a79c1fd209072bebd4e76b3bb914311b795a1260a974e1d13be"
  version "0.1.93"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
