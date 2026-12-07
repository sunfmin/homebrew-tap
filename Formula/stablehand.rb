class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.95/stablehand-0.1.95-macos-universal.tar.gz"
  sha256 "584db0e368bcb5efcd135e00a088d01b6ad7a553e211cfe6228e78f0b58c7ea2"
  version "0.1.95"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
