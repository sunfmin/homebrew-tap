class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.93/rolesmith-0.1.93-macos-universal.tar.gz"
  sha256 "8ec905582b9ab10de037e6103aeb0824f9b003959a78d7b36b7daeeb90806b76"
  version "0.1.93"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
