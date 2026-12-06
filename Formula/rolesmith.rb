class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.69/rolesmith-0.1.69-macos-universal.tar.gz"
  sha256 "25024c3bba7336bb6e14dc3290693d860ca75d04f0ead6ecff8086752da89437"
  version "0.1.69"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
