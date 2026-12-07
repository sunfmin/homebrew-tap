class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.88/rolesmith-0.1.88-macos-universal.tar.gz"
  sha256 "39e5b98a356ed7ca086edd2f92e7571cabb2079a269ea05b77b6d328571320e7"
  version "0.1.88"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
