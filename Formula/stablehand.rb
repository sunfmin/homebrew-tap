class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.129/stablehand-0.1.129-macos-universal.tar.gz"
  sha256 "8a88900b1667d608d7a4ba828c0f9b225d1b7245dda78efcf5437c78782b3af4"
  version "0.1.129"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
