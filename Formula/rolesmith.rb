class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.28/rolesmith-0.1.28-macos-universal.tar.gz"
  sha256 "7ca885ad87e3ed0ac470bc8a907e618b843fd738d59dd7af14edb8d87bd930d0"
  version "0.1.28"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
