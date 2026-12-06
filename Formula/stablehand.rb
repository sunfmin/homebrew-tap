class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.68/stablehand-0.1.68-macos-universal.tar.gz"
  sha256 "fa6b7765c5bf8666d4b2e9ef21af2fe1e929067e553290ba72b407f83ba5a0dc"
  version "0.1.68"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
