class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.59/stablehand-0.1.59-macos-universal.tar.gz"
  sha256 "8cc71a12444d530fb08f81e2004de50b3e409d59f291911dcd12540ff8457874"
  version "0.1.59"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
