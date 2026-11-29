class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.26/rolesmith-0.1.26-macos-universal.tar.gz"
  sha256 "cd3bc5292bb165672b17769c5fab4063b79ce8fc2bb9ef2c778b600e8d206158"
  version "0.1.26"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
