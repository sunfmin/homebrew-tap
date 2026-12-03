class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.39/stablehand-0.1.39-macos-universal.tar.gz"
  sha256 "c89a1a1178f75fbd735b6bce104da664658c91b1b0753b77f9ce80a6eed16e7f"
  version "0.1.39"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
