class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.34/rolesmith-0.1.34-macos-universal.tar.gz"
  sha256 "0b85402e6c04ae50d8f0287a505ec3a071f8bccf15679e2a81399db2dd2f4bb4"
  version "0.1.34"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
