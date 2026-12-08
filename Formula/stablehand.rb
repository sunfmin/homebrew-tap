class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.106/stablehand-0.1.106-macos-universal.tar.gz"
  sha256 "40efb4c6e85848558a60dd7ff6346a3e48a6d17823f657e857d9c52fae563fb0"
  version "0.1.106"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
