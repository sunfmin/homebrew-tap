class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.62/stablehand-0.1.62-macos-universal.tar.gz"
  sha256 "cd27bd0454ad2e07b21091cccc1647f39ffee1f40df36092914f44cd5e369a45"
  version "0.1.62"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
