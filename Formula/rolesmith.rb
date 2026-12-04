class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.43/rolesmith-0.1.43-macos-universal.tar.gz"
  sha256 "649d704bc8382a4440c9dd3ce6bfa480c5d87e4310b9f272270b23ed6e6f889d"
  version "0.1.43"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
