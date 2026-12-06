class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.72/rolesmith-0.1.72-macos-universal.tar.gz"
  sha256 "cef95fabe47d4030d7bfcdd26cb94e9c58bbbb33a0f7b68740fb5e76bc7cdf60"
  version "0.1.72"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
