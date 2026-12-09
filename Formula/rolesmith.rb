class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.99/rolesmith-0.1.99-macos-universal.tar.gz"
  sha256 "c89bc07b6ac7a88469efaf5dc24d4853412ea7f6cf953a2bc37f8f24fcfca719"
  version "0.1.99"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
