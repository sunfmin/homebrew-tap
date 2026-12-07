class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.93/stablehand-0.1.93-macos-universal.tar.gz"
  sha256 "3274cf3e53d51cb08df946ac36ad9d07e1d6302f7a64b9c9fc85dcd9be017c5a"
  version "0.1.93"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
