class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.72/stablehand-0.1.72-macos-universal.tar.gz"
  sha256 "21c24f500f34b1db1dc272c987e1fa59aada97cb75e7b159f09cf4c336ed4922"
  version "0.1.72"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
