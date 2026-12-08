class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.154/slimfit-0.1.154-macos-universal.tar.gz"
  sha256 "2b365e3cd1a61ddef16441355d17d4168a171ac01641a617e0f882d4ecd8c289"
  version "0.1.154"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
