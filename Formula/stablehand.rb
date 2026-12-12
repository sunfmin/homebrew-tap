class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.124/stablehand-0.1.124-macos-universal.tar.gz"
  sha256 "5e16166aed35e21b728258a5908fc269662b71c2317a540102bdf67013f3ca0e"
  version "0.1.124"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
