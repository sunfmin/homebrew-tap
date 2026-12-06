class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.105/slimfit-0.1.105-macos-universal.tar.gz"
  sha256 "e69f5acea648a5f2760e953b6a4445eec65917cee12c34085d019d3e763c3c56"
  version "0.1.105"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
