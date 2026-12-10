class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.105/rolesmith-0.1.105-macos-universal.tar.gz"
  sha256 "5e02a327e33080a531f15b01755f3c0ec399e13b892f338d5f12132eb120ebbf"
  version "0.1.105"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
