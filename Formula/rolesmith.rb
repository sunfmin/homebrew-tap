class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.59/rolesmith-0.1.59-macos-universal.tar.gz"
  sha256 "751127d00d724dcd28f38cb9dc5fba0bf2990e6d25f9e400ac2131fc511ae7ca"
  version "0.1.59"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
