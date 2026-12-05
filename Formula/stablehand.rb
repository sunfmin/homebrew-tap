class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.65/stablehand-0.1.65-macos-universal.tar.gz"
  sha256 "12f5320c6381109b03f9d3b93c8b5b2e7a98a3caeb104ab2d2403ea0a25a2066"
  version "0.1.65"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
