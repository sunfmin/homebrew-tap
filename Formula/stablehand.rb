class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.116/stablehand-0.1.116-macos-universal.tar.gz"
  sha256 "d56c5bc2bb26db1b70045bdaa097630e704e2ef0b41b8463574f17c5fbadfd23"
  version "0.1.116"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
