class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.48/rolesmith-0.1.48-macos-universal.tar.gz"
  sha256 "f98e23d4d5611dc7ea44af524fec569fac684244ddfa6e32fccba1fde347b367"
  version "0.1.48"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
