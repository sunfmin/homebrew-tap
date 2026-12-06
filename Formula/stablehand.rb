class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.79/stablehand-0.1.79-macos-universal.tar.gz"
  sha256 "12079967dc5916d75e1dbbd33fdf6fef98ec7710529d265aeaddd6cc3fe93b90"
  version "0.1.79"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
