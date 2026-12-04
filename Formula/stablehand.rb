class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.43/stablehand-0.1.43-macos-universal.tar.gz"
  sha256 "fede80e984fc66b31d32b1c8cb205e3f7f34ad65860889a3cf264d65ab75c476"
  version "0.1.43"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
