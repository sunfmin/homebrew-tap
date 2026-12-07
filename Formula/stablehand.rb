class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.94/stablehand-0.1.94-macos-universal.tar.gz"
  sha256 "3fbeedc1e9527544e9135ef5a4aab7a72b7d5a481467b94847d2036dc9903341"
  version "0.1.94"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
