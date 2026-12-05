class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.51/stablehand-0.1.51-macos-universal.tar.gz"
  sha256 "5444d5f48c946314a6600e9d4a501da8fcce70f5c03a1c48f901de9896bccebe"
  version "0.1.51"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
