class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.116/sesame-0.1.116-macos-universal.tar.gz"
  sha256 "0ccf58d45904a79608f2c1fd58fdf9927affafa1f2c92c76ec0ceca87eae93b9"
  version "0.1.116"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
