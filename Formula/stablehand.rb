class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.105/stablehand-0.1.105-macos-universal.tar.gz"
  sha256 "0b329071177eed13c96ce6a3af088c53ec27c663938980b3a71849a51b45a83e"
  version "0.1.105"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
