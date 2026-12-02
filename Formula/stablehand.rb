class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.35/stablehand-0.1.35-macos-universal.tar.gz"
  sha256 "3bc80ba9dc05b2b63b681a28d9ce43ea27e0a0a2a7c1d979a7c2077b0b86304d"
  version "0.1.35"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
