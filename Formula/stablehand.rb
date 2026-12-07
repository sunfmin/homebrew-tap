class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.86/stablehand-0.1.86-macos-universal.tar.gz"
  sha256 "adbedf48ea12ea263305f7933407ed0687d0ab9dcbfeab086b5ff36d73ea38a5"
  version "0.1.86"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
