class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.152/slimfit-0.1.152-macos-universal.tar.gz"
  sha256 "15369090eb66e70fb8380ad0e457a6aac83d7db0d837c440b141ff2d1edaaeeb"
  version "0.1.152"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
