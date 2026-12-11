class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.119/stablehand-0.1.119-macos-universal.tar.gz"
  sha256 "53dbbd438475d766cdc33d69d27012d5ea301ee6e4d10b1cbd8ed9f71f02bf75"
  version "0.1.119"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
