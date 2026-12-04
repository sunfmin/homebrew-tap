class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.42/rolesmith-0.1.42-macos-universal.tar.gz"
  sha256 "39fdd0f6c3b20e4a341e2fe74487525c7a78c85b9371e103a7166f9ca62fffd2"
  version "0.1.42"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
