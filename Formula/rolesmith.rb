class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.102/rolesmith-0.1.102-macos-universal.tar.gz"
  sha256 "91d4b89ceb54732e0af8e60ab06aada3b05cd3486ba220551c5e7b8ae7769505"
  version "0.1.102"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
