class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.109/stablehand-0.1.109-macos-universal.tar.gz"
  sha256 "d924352b6a08218deb81a0615f9a0301fe22f7833ebe97451be1dfe3eb84f941"
  version "0.1.109"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
