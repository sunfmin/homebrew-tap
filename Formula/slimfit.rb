class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.120/slimfit-0.1.120-macos-universal.tar.gz"
  sha256 "b699171d5326cbc5ee785024ec47e9610906826f09dcc4785477a688a0510c56"
  version "0.1.120"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
