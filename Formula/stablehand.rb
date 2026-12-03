class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.36/stablehand-0.1.36-macos-universal.tar.gz"
  sha256 "3c83cf91b3c49e8d96f789bbb53c76d8fa2c1c55a7decb04304a7874f2734d63"
  version "0.1.36"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
