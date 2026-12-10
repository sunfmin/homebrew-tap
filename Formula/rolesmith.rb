class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.103/rolesmith-0.1.103-macos-universal.tar.gz"
  sha256 "890f4820b5992bfb10b0805c2ea902d7b9dd9f3f53a8d4257b16c396085d69fb"
  version "0.1.103"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
