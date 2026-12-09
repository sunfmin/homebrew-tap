class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.111/stablehand-0.1.111-macos-universal.tar.gz"
  sha256 "f2246582f04cd849395b7c23b44f3dd683e59258ed0336afbc5bb9e69f8742cc"
  version "0.1.111"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
