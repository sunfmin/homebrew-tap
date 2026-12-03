class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.30/rolesmith-0.1.30-macos-universal.tar.gz"
  sha256 "86deb30df2b006cafe32c36a62776c8f83da1b38b5216f431bd82d766951d68f"
  version "0.1.30"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
