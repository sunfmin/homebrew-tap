class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.92/stablehand-0.1.92-macos-universal.tar.gz"
  sha256 "f8ba000e5128d62ff491ab7e142b286ef1b68d6cfe08d3fe7655949e9173eff1"
  version "0.1.92"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
