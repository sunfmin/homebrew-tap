class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.37/rolesmith-0.1.37-macos-universal.tar.gz"
  sha256 "01fdfe4c2ac205f648c0c896ad3ae802e69c1f7b708e8f65ad63b3a2337707fb"
  version "0.1.37"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
