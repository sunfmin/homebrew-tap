class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.118/stablehand-0.1.118-macos-universal.tar.gz"
  sha256 "642f745704523fb48b756f1770a6452d95c47232dd8a3fa37e0aadaa8be5e32e"
  version "0.1.118"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
