class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.110/slimfit-0.1.110-macos-universal.tar.gz"
  sha256 "fa2e21d3c1a9b72a04e5e33e4269279e375c2f2fae3302afad1b47b07806d4d6"
  version "0.1.110"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
