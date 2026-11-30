class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.27/rolesmith-0.1.27-macos-universal.tar.gz"
  sha256 "4a3be4e953f22ca62f05d8c12d8215f6179d24eb91b7022d4733bf2066547e3e"
  version "0.1.27"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
