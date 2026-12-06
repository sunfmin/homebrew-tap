class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.78/stablehand-0.1.78-macos-universal.tar.gz"
  sha256 "72e65803939244ce9966efe80380a8eb169dda92e73c4a82fe1c840b4bfa422c"
  version "0.1.78"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
