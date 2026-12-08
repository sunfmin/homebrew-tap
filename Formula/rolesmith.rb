class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.98/rolesmith-0.1.98-macos-universal.tar.gz"
  sha256 "9ed8f9edebd0c6f92ec2bc9ea64a8d9d118862414bfaacdf8f71ac055a3b2ca4"
  version "0.1.98"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
