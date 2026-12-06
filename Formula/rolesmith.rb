class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.62/rolesmith-0.1.62-macos-universal.tar.gz"
  sha256 "b50aa5363ac5ecc8bb11c65e8ae61b60d53bec1ea859bfe4150b786ac778fc4b"
  version "0.1.62"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
