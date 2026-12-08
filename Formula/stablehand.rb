class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.102/stablehand-0.1.102-macos-universal.tar.gz"
  sha256 "489a0a616df7ff88081e0542d9044d8454842ae10ed1f46907ddd9ec0723cb30"
  version "0.1.102"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
