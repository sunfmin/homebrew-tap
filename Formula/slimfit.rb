class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.97/slimfit-0.1.97-macos-universal.tar.gz"
  sha256 "981fa4baa387b75a2814d62e8d6836c912087fcdc10cf9b99014b21fd7c17af1"
  version "0.1.97"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
