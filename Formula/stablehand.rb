class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.67/stablehand-0.1.67-macos-universal.tar.gz"
  sha256 "a4ddb761ff0fd9a8163235e54681c25b0430a3bcde259476bae88669c3ed2804"
  version "0.1.67"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
