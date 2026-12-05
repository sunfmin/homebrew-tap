class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.45/rolesmith-0.1.45-macos-universal.tar.gz"
  sha256 "6f3543fb5be47da03c930f9fba5113ed512755af5a350c56b592e775a0ec8ac0"
  version "0.1.45"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
