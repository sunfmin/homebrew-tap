class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.55/stablehand-0.1.55-macos-universal.tar.gz"
  sha256 "dcc5405c164aafc4e2576449d93379eb48918f0f02a418ed30562ff267e8bf41"
  version "0.1.55"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
