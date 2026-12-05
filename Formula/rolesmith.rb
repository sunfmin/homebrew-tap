class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.46/rolesmith-0.1.46-macos-universal.tar.gz"
  sha256 "288b85ad6efc985d3a12bef3bb8136bae2c8a77e6f5c27087bfcef6f66447e9b"
  version "0.1.46"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
