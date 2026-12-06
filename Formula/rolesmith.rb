class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.74/rolesmith-0.1.74-macos-universal.tar.gz"
  sha256 "5785aa716d8afdc4c340776e4d28933327fbb1343a698cb794057bd31807625d"
  version "0.1.74"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
