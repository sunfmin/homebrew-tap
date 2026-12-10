class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.115/stablehand-0.1.115-macos-universal.tar.gz"
  sha256 "5798a35af88ab412ac76e3fe4452f639c1db6dfd0f6e88fa6b75cf1737d82554"
  version "0.1.115"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
