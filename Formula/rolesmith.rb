class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.113/rolesmith-0.1.113-macos-universal.tar.gz"
  sha256 "3f4ebd551e7493caaa636447a9208b65824a0d32fcaa8208d45b8b463da2d5c7"
  version "0.1.113"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
