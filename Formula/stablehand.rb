class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.50/stablehand-0.1.50-macos-universal.tar.gz"
  sha256 "32a531d0eb7abffbb7f9d5a1d41bf151f4f21e6185bd572571dd3f2a981bf50a"
  version "0.1.50"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
