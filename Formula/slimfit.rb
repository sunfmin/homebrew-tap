class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.125/slimfit-0.1.125-macos-universal.tar.gz"
  sha256 "2242a5f3738f6991a0fedd50083ffe835a82a12bc6c43704c29b90fd8f264870"
  version "0.1.125"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
