class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.113/stablehand-0.1.113-macos-universal.tar.gz"
  sha256 "73391a87cad294a733231150dab640314569c03a83dce8cb504f3689dd4937c6"
  version "0.1.113"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
