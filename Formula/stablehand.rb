class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.99/stablehand-0.1.99-macos-universal.tar.gz"
  sha256 "ddd78ccb04764a1183ace18466b35b76fcf87fbc420c64bdad5f1b79cdc7429a"
  version "0.1.99"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
