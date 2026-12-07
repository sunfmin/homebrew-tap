class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.84/stablehand-0.1.84-macos-universal.tar.gz"
  sha256 "8e7d731dd655b507db8c31fd02c2f50b2a2e78bfea0c3b3c97b220252a1db3b5"
  version "0.1.84"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
