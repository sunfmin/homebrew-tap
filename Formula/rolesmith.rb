class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.120/rolesmith-0.1.120-macos-universal.tar.gz"
  sha256 "e2683dcb0b87457bec9f90c7db2fec17c85b14fc3e2ef25981857869823a34c3"
  version "0.1.120"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
