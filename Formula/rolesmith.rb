class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.36/rolesmith-0.1.36-macos-universal.tar.gz"
  sha256 "3813893b14d0f120bfd48a2402fa1f27aacd90d0c7d67aa06da559ff2278566a"
  version "0.1.36"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
