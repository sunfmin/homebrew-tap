class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.125/stablehand-0.1.125-macos-universal.tar.gz"
  sha256 "1bf20d9608a5c856deab612e2950b237ab96c1580315bc6bf9ba89ddaa62fa06"
  version "0.1.125"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
