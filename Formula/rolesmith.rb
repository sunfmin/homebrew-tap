class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.56/rolesmith-0.1.56-macos-universal.tar.gz"
  sha256 "8342d36e859a6dd5e5e41ee2036f9bd1d6e43df9a9c3f2ed6f269abac0bac995"
  version "0.1.56"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
