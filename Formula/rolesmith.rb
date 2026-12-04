class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.40/rolesmith-0.1.40-macos-universal.tar.gz"
  sha256 "0d09ca5582bd9f2d00196a9c7e4c5a6fc3561893e9fc0ab347aa1f030f8dbad8"
  version "0.1.40"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
