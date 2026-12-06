class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.73/rolesmith-0.1.73-macos-universal.tar.gz"
  sha256 "36f46f51bc26a9260d097fd4be687f69be1adb214c33dfd10279c4e464888d98"
  version "0.1.73"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
