class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.92/rolesmith-0.1.92-macos-universal.tar.gz"
  sha256 "a5e4f57a006f37e686ee23befcb989e800b48c67ca3fbdea271cc9592b87a759"
  version "0.1.92"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
