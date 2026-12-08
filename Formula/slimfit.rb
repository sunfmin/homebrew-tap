class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.153/slimfit-0.1.153-macos-universal.tar.gz"
  sha256 "9654495e3989a900e09f513bb4e87d3777830ec5b666212199a5327b02d7c87a"
  version "0.1.153"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
