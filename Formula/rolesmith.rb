class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.75/rolesmith-0.1.75-macos-universal.tar.gz"
  sha256 "6d84af7606dcb1934f541eb62dd70ea7089b087c62014ea3d6eed0610524015d"
  version "0.1.75"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
