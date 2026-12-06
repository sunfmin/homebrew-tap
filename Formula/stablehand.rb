class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.70/stablehand-0.1.70-macos-universal.tar.gz"
  sha256 "5f96cff7e5e71e55573eb62dbc1bbea6e1f24ad9e4c422bd8bf345d44504e7b0"
  version "0.1.70"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
