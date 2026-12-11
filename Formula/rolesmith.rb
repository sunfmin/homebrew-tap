class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.111/rolesmith-0.1.111-macos-universal.tar.gz"
  sha256 "559397c0498fad2b73fcdcbb6fc0eb54420f6a6c2c73aec09e459e0c9c6e4622"
  version "0.1.111"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
