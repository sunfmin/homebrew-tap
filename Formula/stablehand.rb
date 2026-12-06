class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.73/stablehand-0.1.73-macos-universal.tar.gz"
  sha256 "6fc37ec638560f92d5c0357d031e6ff5a1aaf2efd61db4301e3033b54a3b7fe8"
  version "0.1.73"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
