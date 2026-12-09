class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.100/rolesmith-0.1.100-macos-universal.tar.gz"
  sha256 "44fc4952d2b67bd9db8bd87a580d95a5c0d5cdd40422ea619793b0ba5ead3597"
  version "0.1.100"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
