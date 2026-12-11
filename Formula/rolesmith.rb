class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.108/rolesmith-0.1.108-macos-universal.tar.gz"
  sha256 "fe807e2c3ba1de24fac50154f974cdf4954af12f35fad1e776dd17357352e685"
  version "0.1.108"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
