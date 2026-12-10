class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.166/slimfit-0.1.166-macos-universal.tar.gz"
  sha256 "3fa7b25fefe6a2c034912d4365e3c751a91f45fac09433024956b8b8e6d33c08"
  version "0.1.166"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
