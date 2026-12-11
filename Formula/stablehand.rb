class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.120/stablehand-0.1.120-macos-universal.tar.gz"
  sha256 "393c8c0b02e4aae112db1b8d05251265143653ae490aad94ac2fd1dce3d8d2e8"
  version "0.1.120"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
