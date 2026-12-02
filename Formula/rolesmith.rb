class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.29/rolesmith-0.1.29-macos-universal.tar.gz"
  sha256 "e112fbda3ab05ef5ececb57ced0e7ee9174814ff1fedbf68812afd7db85a5216"
  version "0.1.29"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
