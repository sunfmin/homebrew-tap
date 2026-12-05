class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.60/stablehand-0.1.60-macos-universal.tar.gz"
  sha256 "c3b8adcd20e291b5e65a03b80ab51ecc2f510baddd8e9e8f94c4253733086350"
  version "0.1.60"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
