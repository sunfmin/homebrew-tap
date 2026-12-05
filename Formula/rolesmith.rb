class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.52/rolesmith-0.1.52-macos-universal.tar.gz"
  sha256 "e894d2d2a23b94970f239431b3e832102daf548ece474dd5cfe19092bc93055e"
  version "0.1.52"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
