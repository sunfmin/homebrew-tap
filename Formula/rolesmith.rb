class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.117/rolesmith-0.1.117-macos-universal.tar.gz"
  sha256 "54bc4d9726c42acd78f7528cfdebf3444bc6088236d1f5df6b9b100bd19c93d9"
  version "0.1.117"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
