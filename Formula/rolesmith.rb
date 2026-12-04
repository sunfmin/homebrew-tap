class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.38/rolesmith-0.1.38-macos-universal.tar.gz"
  sha256 "ce9c9b780638e62acaa7e0e1255163e14d4fd9a76da7a508afeed1af0a7c2c52"
  version "0.1.38"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
