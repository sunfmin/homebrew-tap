class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.132/stablehand-0.1.132-macos-universal.tar.gz"
  sha256 "13e46fc7317da66b45478d467de60f95fdfa7192ccc60975514994d2b885b483"
  version "0.1.132"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
