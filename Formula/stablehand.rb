class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.37/stablehand-0.1.37-macos-universal.tar.gz"
  sha256 "b5c5a2d35815b7a14bedc0356b026124cad4356dbba38a2846d347481c09b950"
  version "0.1.37"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
