class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.61/stablehand-0.1.61-macos-universal.tar.gz"
  sha256 "acd5590f0c87d03260fc811592db821f676fd8f9c392a1387b850f5f44e58782"
  version "0.1.61"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
