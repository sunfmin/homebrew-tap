class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.96/rolesmith-0.1.96-macos-universal.tar.gz"
  sha256 "9597f5f6b8a095a31123e59cdae9515a4bc210559ad9e561a90530b766157e95"
  version "0.1.96"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
