class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.41/stablehand-0.1.41-macos-universal.tar.gz"
  sha256 "51b2e33b54eaecbd862171b2d1708c0845e2fca45750c6ef6dd47feac56c549f"
  version "0.1.41"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
