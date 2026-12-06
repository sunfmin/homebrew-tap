class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.66/rolesmith-0.1.66-macos-universal.tar.gz"
  sha256 "007568e891b5cf397ecfa0dc8af96809f78ebf37064b301988b00576cf820242"
  version "0.1.66"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
