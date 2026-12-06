class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.60/rolesmith-0.1.60-macos-universal.tar.gz"
  sha256 "4097b893ebd07544cd4be941222bb5701381c84e2a020b1f6721ff97da6f9a63"
  version "0.1.60"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
