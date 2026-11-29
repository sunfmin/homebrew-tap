class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.31/stablehand-0.1.31-macos-universal.tar.gz"
  sha256 "e74965183f2ea3fb08e1ffed5d7cf6d8ad2494f250a217e7a73c8f18f70b9882"
  version "0.1.31"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
