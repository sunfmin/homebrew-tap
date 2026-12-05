class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.49/rolesmith-0.1.49-macos-universal.tar.gz"
  sha256 "2678b03661d82e90f455e9cd6f578dc505a6ca0b99eb1f568f6c203917eee48d"
  version "0.1.49"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
