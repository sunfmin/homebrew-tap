class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.107/stablehand-0.1.107-macos-universal.tar.gz"
  sha256 "0bcfd7278e9cd004c321da475798de8079e3401bccf8281c66c8b08836c770a6"
  version "0.1.107"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
