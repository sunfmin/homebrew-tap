class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.63/rolesmith-0.1.63-macos-universal.tar.gz"
  sha256 "6dcfcf3dfe4d30d4c487cce4b8c3a5346ded60d2013358b9fffd3dd2d999ed29"
  version "0.1.63"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
