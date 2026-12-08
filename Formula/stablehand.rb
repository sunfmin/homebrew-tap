class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.104/stablehand-0.1.104-macos-universal.tar.gz"
  sha256 "c169f83f5252cc0da07f4395175566f196a9aef017e9b70364cf62f77aa5bb1c"
  version "0.1.104"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
