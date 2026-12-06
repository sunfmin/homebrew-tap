class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.76/stablehand-0.1.76-macos-universal.tar.gz"
  sha256 "253ef0738b2d2ffa295c827330069f6980a1918ff27eaacfa6dea96b15eef65c"
  version "0.1.76"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
