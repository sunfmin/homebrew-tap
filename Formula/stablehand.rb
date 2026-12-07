class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.83/stablehand-0.1.83-macos-universal.tar.gz"
  sha256 "2d653976fea9674d423308c41d41dc78b44b6393c64dac9b178d781d155ee9fa"
  version "0.1.83"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
