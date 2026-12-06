class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.75/stablehand-0.1.75-macos-universal.tar.gz"
  sha256 "bf6710cafd685b41bfc353f9d13eaf709fcc463bda247e66b6f3d1e166f346d2"
  version "0.1.75"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
