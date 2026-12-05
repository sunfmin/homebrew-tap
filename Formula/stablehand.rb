class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.64/stablehand-0.1.64-macos-universal.tar.gz"
  sha256 "057d88b2eecbff1a4ecd32c1954ce4282dad470f3450ba664c0ccc90a53a12b0"
  version "0.1.64"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
