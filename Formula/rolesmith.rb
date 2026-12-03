class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.32/rolesmith-0.1.32-macos-universal.tar.gz"
  sha256 "a80640936652b03309a127ae8059a5d77e287b0ac144fc84129eeb4bebee1342"
  version "0.1.32"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
