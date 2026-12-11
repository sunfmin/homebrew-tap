class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.107/rolesmith-0.1.107-macos-universal.tar.gz"
  sha256 "11fb6962a7864ea007e460562a5ef218b35900b3faeb3713e9dfe1c84b23fdab"
  version "0.1.107"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
